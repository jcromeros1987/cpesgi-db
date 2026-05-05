import sys
import os
import pyodbc # driver sql
import psycopg2 # driver postgre
import logging

from dotenv import load_dotenv
from datetime import datetime
from psycopg2.extras import execute_values

datePattern = "%Y%m%d_%H%M%S.%f"
print(f"{datetime.now().strftime(datePattern)[:-3]} Started")

logger = logging.getLogger(__name__)
log_base_dir = os.path.join(os.environ.get("HOME", "/app"), "log")
os.makedirs(log_base_dir, exist_ok=True)
log_filename = f"{os.path.basename(sys.argv[0])}.log"
log_path = os.path.join(log_base_dir, log_filename)
open(log_path, "a", encoding="utf-8").close()
#logging.basicConfig(filename=log_path, level=logging.INFO)
logging.basicConfig(filename=log_path, level=logging.DEBUG)

logger.info('Started')
if len(sys.argv) != 2:
  print(f"Usage: python {sys.argv[0]} Fundanet_Estimulos_Table")
  print(f"  Fundanet_Estimulos_Table : EstimulosCatedra|EstimulosEspeciales")
  quit()

otable = sys.argv[1]
print(f"otable = {otable}")

load_dotenv()

oconnstring = f"DRIVER={os.environ.get('O_DRIVER')};SERVER={os.environ.get('O_SERVER')};DATABASE={os.environ.get('O_DATABASE')};UID={os.environ.get('O_UID')};PWD={os.environ.get('O_PWD')};TrustServerCertificate={os.environ.get('O_TrustServerCertificate')};"
oconn = pyodbc.connect(oconnstring)
print(f"oconn = {oconn}")

dconnstring = f"host={os.environ.get('D_host')} dbname={os.environ.get('D_dbname')} port={os.environ.get('D_port')} user={os.environ.get('D_user')} password={os.environ.get('D_password')}"
dconn = psycopg2.connect(dconnstring)
print(f"dconn = {dconn}")

ocursor = oconn.cursor()
dcursor = dconn.cursor()

if otable == "EstimulosCatedra" or otable == "EstimulosEspeciales":
  select = f"SELECT NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,TRIM(e.Dependencia) Dependencia,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e";
#elif otable == "EstimulosHonorisCausa":
#  select = f"SELECT NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,TRIM(e.Dependencia) Dependencia,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e";
#elif otable == "EstimulosPepasig":
#  select = f"SELECT NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,e.NumeroHorasSemana,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e";

ocursor.execute(select)
logger.debug(select)

dcursor.execute("select * from public.persona order by 1 asc")
personaDict = {fila[3]:fila[0] for fila in dcursor.fetchall()} # numero_empleado id_persona
print(f"personaDict {len(personaDict)}")

odEstimulosDict = { # origin(sql) destination(postgre) dictionary
    "EstimulosCatedra": "Cátedra especial",
    "EstimulosEspeciales": "Estímulo especial",
    "EstimulosEquivalencia": "Estímulo por equivalencia",
    "EstimulosHonorisCausa": "Honoris",
    "EstimulosPaspa": "PASPA",
    "EstimulosPepasig": "PEPASIG",
    "EstimulosPride": "PRIDE",
    "EstimulosPun": "PUN",
    "EstimulosRdunja": "RDUNJA",
    "EstimulosReccat": "RECCAT",
    "EstimulosSnca": "SNCA",
    "EstimulosSni": "SNI"
}
print(f"odEstimulosDict {len(odEstimulosDict)} : {odEstimulosDict}")

dcursor.execute("select * from public.tipo_estimulo te where te.activo = 'S' order by 1 asc")
estimulosDict = {fila[1]:fila[0] for fila in dcursor.fetchall()} # nombre id_tipo_estimulo
print(f"estimulosDict {len(estimulosDict)} : {estimulosDict}")

dcursor.execute(f"select trim(codigo_estimulo_otorgado), id_estimulo_otorgado from public.estimulo_otorgado eo where eo.id_tipo_estimulo = {estimulosDict.get(odEstimulosDict.get(otable, None), None)} order by codigo_estimulo_otorgado")
estimuloOtorgadoDict = {fila[0]:fila[1] for fila in dcursor.fetchall()} # codigo_estimulo_otorgado id_estimulo_otorgado
print(f"estimuloOtorgadoDict {len(estimuloOtorgadoDict)} : {estimuloOtorgadoDict}")

sql_insert = "INSERT INTO public.estimulo(id_estimulo_otorgado,id_persona,id_pais,id_entidad_destino,id_convocatoria_estimulos,dependencia,id_gran_area,id_area,numero_horas_semana,fecha_desde,fecha_hasta,entidad_destino,created_at,updated_at) VALUES %s"
#sql_insert = """
#  INSERT INTO public.estimulo(id_estimulo_otorgado,id_persona,id_pais,id_entidad_destino,id_convocatoria_estimulos,dependencia,id_gran_area,id_area,numero_horas_semana,fecha_desde,fecha_hasta,entidad_destino,created_at,updated_at)
#  VALUES(%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
#  """
estilmulosList = []
records = []

i = 0
j = 0 # estimulos insertados
for row in ocursor: # for estimulos
  estilmulosList.append(row)
  if otable == "EstimulosCatedra" or otable == "EstimulosEspeciales":
    row.CodigoEstimuloOtorgado = str(int(row.CodigoEstimuloOtorgado))
    id_estimulo_otorgado = estimuloOtorgadoDict.get(row.CodigoEstimuloOtorgado, None)
    row.Dependencia = str(int(row.Dependencia))
  #elif otable == "EstimulosHonorisCausa":
  #  row.Dependencia = str(int(row.Dependencia))
  #elif otable == "EstimulosPepasig":
  #  row.Dependencia = str(int(row.Dependencia))
  record = (
    id_estimulo_otorgado, # 2 id_estimulo_otorgado
    personaDict.get(row.NumeroEmpleado.strip(), None), # 3 id_persona
    None, # 4 id_pais
    None, # 5 id_entidad_destino
    None, # 6 id_convocatoria_estimulos
    row.Dependencia, # 7 dependencia
    None, # 8 gran_area
    None, # 9 area
    None, # 10 numero_horas_semana
    row.FechaDesde, # 11 fecha_desde
    row.FechaHasta, # 12 fecha_hasta
    None, # 13 entidad_destino
    row.FechaCreacion, # 14 created_at
    None, # updated_at # 15 updated_at
  )
  records.append(record)
  i = i + 1  

print(f"{i} {len(estilmulosList)}")
print(f"{i} {len(records)}")

try:
  execute_values(dcursor,sql_insert,records,page_size=1000)
  dconn.commit()
  print(f"{otable} insertados {len(records)}")
except Exception as e:
  dconn.rollback()
  print(f"Error en insert masivo: {e}")

ocursor.close()
oconn.close()
dcursor.close()
dconn.close()
print(f"{datetime.now().strftime(datePattern)[:-3]} Finished")

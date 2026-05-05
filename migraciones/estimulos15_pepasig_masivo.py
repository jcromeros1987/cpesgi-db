import sys
import os
import pyodbc # driver sql
import psycopg2 # driver postgre
import logging

from dotenv import load_dotenv
from datetime import datetime
from psycopg2.extras import execute_values

from commons import odEstimulosDict

logger = logging.getLogger(__name__)
log_base_dir = os.path.join(os.environ.get("HOME", "/app"), "log")
os.makedirs(log_base_dir, exist_ok=True)
log_filename = f"{os.path.basename(sys.argv[0])}.log"
log_path = os.path.join(log_base_dir, log_filename)
open(log_path, "a", encoding="utf-8").close()
logging.basicConfig(filename=log_path, level=logging.DEBUG)
datePattern = "%Y%m%d_%H%M%S.%f"

print(f"{datetime.now().strftime(datePattern)[:-3]} Started")
logger.info(f'{datetime.now().strftime(datePattern)[:-3]} Started')

if len(sys.argv) != 2:
  print(f"Usage: python {sys.argv[0]} Fundanet_Estimulos_Table")
  print(f"  Fundanet_Estimulos_Table : EstimulosHonorisCausa|EstimulosPepasig|EstimulosSnca|EstimulosPaspa")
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

if otable == "EstimulosHonorisCausa":
  dcursor.execute("select ga.nombre,ga.id_gran_area from public.gran_area ga where ga.activo = 'S' order by 1 asc")
  granAreaDict = {row[0]:row[1] for row in dcursor.fetchall()}
  print(f"granAreaDict {len(granAreaDict)} : {granAreaDict}")
  select = f"SELECT NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,TRIM(e.GranArea) GranArea,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e";
elif otable == "EstimulosPepasig":
  select = f"SELECT NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,e.NumeroHorasSemana,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e";
elif otable == "EstimulosSnca":
  dcursor.execute("SELECT TRIM(ga.nombre),ga.id_gran_area FROM public.gran_area ga WHERE ga.activo = 'S' ORDER BY 1 ASC")
  granAreaDict = {row[0]:row[1] for row in dcursor.fetchall()}
  granAreaDictUpper = {k.upper(): v for k, v in granAreaDict.items()}
  print(f"granAreaDictUpper {len(granAreaDictUpper)} : {granAreaDictUpper}")
  dcursor.execute("SELECT TRIM(a.nombre),a.id_area FROM public.area a WHERE a.activo = 'S' ORDER BY 1 ASC")
  areaDict = {row[0]:row[1] for row in dcursor.fetchall()}
  areaDictUpper = {k.upper(): v for k, v in areaDict.items()}
  print(f"areaDictUpper {len(areaDictUpper)} : {areaDictUpper}")
  select = f"SELECT TRIM(NumeroEmpleado) NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,UPPER(TRIM(e.GranArea)) GranArea,UPPER(TRIM(e.Area)) Area,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e ORDER BY e.Identificador";
elif otable == "EstimulosPaspa":
  dcursor.execute("SELECT TRIM(iso_3166_a3) iso_3166_a3, TRIM(iso_3166_a3) id_pais FROM public.pais WHERE iso_3166_a3 IS NOT NULL")
  paisDict = {row[0]: row[1] for row in dcursor.fetchall()}
  print(f"paisDict {len(paisDict)} : {paisDict}")
  dcursor.execute("SELECT TRIM(a.nombre),a.id_entidad_destino FROM public.entidad_destino a WHERE a.activo = 'S' ORDER BY 1 ASC")
  entidadDestinoDict = {row[0]:row[1] for row in dcursor.fetchall()}
  print(f"entidadDestinoDict {len(entidadDestinoDict)} : {entidadDestinoDict}")
  #print(f"entidadDestinoDict {len(entidadDestinoDict)}")
  dcursor.execute("SELECT TRIM(ce.nombre),TRIM(ce.id_convocatoria_estimulos) FROM public.convocatoria_estimulos ce WHERE ce.activo = 'S' ORDER BY 1 ASC")
  convocatoriaEstimulosDict = {row[0]:row[1] for row in dcursor.fetchall()}
  print(f"convocatoriaEstimulosDict {len(convocatoriaEstimulosDict)} : {convocatoriaEstimulosDict}")
  dcursor.execute("SELECT TRIM(ga.nombre),ga.id_gran_area FROM public.gran_area ga WHERE ga.activo = 'S' ORDER BY 1 ASC")
  granAreaDict = {row[0]:row[1] for row in dcursor.fetchall()}
  granAreaDictUpper = {k.upper(): v for k, v in granAreaDict.items()}
  print(f"granAreaDictUpper {len(granAreaDictUpper)} : {granAreaDictUpper}")
  dcursor.execute("SELECT TRIM(a.nombre),a.id_area FROM public.area a WHERE a.activo = 'S' ORDER BY 1 ASC")
  areaDict = {row[0]:row[1] for row in dcursor.fetchall()}
  areaDictUpper = {k.upper(): v for k, v in areaDict.items()}
  print(f"areaDictUpper {len(areaDictUpper)} : {areaDictUpper}")
  select = f"SELECT TRIM(NumeroEmpleado) NumeroEmpleado,TRIM(e.CodigoEstimuloOtorgado) CodigoEstimuloOtorgado,e.FechaDesde,e.FechaHasta,UPPER(TRIM(e.GranArea)) GranArea,UPPER(TRIM(e.Area)) Area, UPPER(TRIM(e.CodigoPaisDestino)) CodigoPaisDestino,TRIM(e.EntidadDestino) EntidadDestino,TRIM(e.Convocatoria) Convocatoria,e.FechaCreacion FROM UNAM_Fundanet_DWM.dbo.{otable} e ORDER BY e.Identificador";

ocursor.execute(select)
#logger.debug(select)

dcursor.execute("SELECT p.* FROM public.persona p ORDER BY 1 ASC")
personaDict = {fila[3]:fila[0] for fila in dcursor.fetchall()} # numero_empleado id_persona
print(f"personaDict {len(personaDict)}")

print(f"odEstimulosDict {len(odEstimulosDict)} : {odEstimulosDict}")

dcursor.execute("select * from public.tipo_estimulo te where te.activo = 'S' order by 1 asc")
estimulosDict = {fila[1]:fila[0] for fila in dcursor.fetchall()} # nombre id_tipo_estimulo
print(f"estimulosDict {len(estimulosDict)} : {estimulosDict}")

dcursor.execute(f"select trim(codigo_estimulo_otorgado), id_estimulo_otorgado from public.estimulo_otorgado eo where eo.id_tipo_estimulo = {estimulosDict.get(odEstimulosDict.get(otable, None), None)} order by codigo_estimulo_otorgado")
estimuloOtorgadoDict = {fila[0]:fila[1] for fila in dcursor.fetchall()} # codigo_estimulo_otorgado id_estimulo_otorgado
print(f"estimuloOtorgadoDict {len(estimuloOtorgadoDict)} : {estimuloOtorgadoDict}")

sql_insert = "INSERT INTO public.estimulo(id_estimulo_otorgado,id_persona,id_pais,id_entidad_destino,id_convocatoria_estimulos,dependencia,id_gran_area,id_area,numero_horas_semana,fecha_desde,fecha_hasta,created_at,updated_at) VALUES %s"
estilmulosList = []
records = []

i = 0
j = 0 # estimulos insertados
for row in ocursor: # for estimulos
  estilmulosList.append(row)
  if otable == "EstimulosHonorisCausa":
    id_estimulo_otorgado = estimuloOtorgadoDict.get(str(int(row.CodigoEstimuloOtorgado)), None)
    id_pais = None
    id_entidad_destino = None
    id_convocatoria_estimulos = None
    id_gran_area = granAreaDict.get(row.GranArea, None)
    id_area = None
    numeroHorasSemana = None
  elif otable == "EstimulosPepasig":
    id_estimulo_otorgado = estimuloOtorgadoDict.get(row.CodigoEstimuloOtorgado, None)
    id_pais = None
    id_entidad_destino = None
    id_convocatoria_estimulos = None
    id_gran_area = None
    id_area = None
    numeroHorasSemana = row.NumeroHorasSemana
  elif otable == "EstimulosSnca":
    id_estimulo_otorgado = estimuloOtorgadoDict.get(str(int(row.CodigoEstimuloOtorgado)), None)
    id_pais = None
    id_entidad_destino = None
    id_convocatoria_estimulos = None
    id_gran_area = granAreaDictUpper.get(row.GranArea, None)
    id_area = areaDictUpper.get(row.Area, None)
    numeroHorasSemana = None
  elif otable == "EstimulosPaspa":
    id_estimulo_otorgado = estimuloOtorgadoDict.get(row.CodigoEstimuloOtorgado, None)
    id_pais = paisDict.get(row.CodigoPaisDestino, None)
    id_entidad_destino = entidadDestinoDict.get(row.EntidadDestino, None)
    id_convocatoria_estimulos = convocatoriaEstimulosDict.get(row.Convocatoria, None)
    id_gran_area = granAreaDictUpper.get(row.GranArea, None)
    id_area = areaDictUpper.get(row.Area, None)
    numeroHorasSemana = None
    
  record = (
    id_estimulo_otorgado, # 2 id_estimulo_otorgado
    personaDict.get(row.NumeroEmpleado.strip(), None), # 3 id_persona
    id_pais, # 4 id_pais
    id_entidad_destino, # 5 id_entidad_destino
    id_convocatoria_estimulos, # 6 id_convocatoria_estimulos
    None, # 7 dependencia
    id_gran_area, # 8 id_gran_area
    id_area, # 9 id_area
    numeroHorasSemana, # 10 numero_horas_semana
    row.FechaDesde, # 11 fecha_desde
    row.FechaHasta, # 12 fecha_hasta
    row.FechaCreacion, # 13 created_at
    None, # updated_at # 14 updated_at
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
logger.info(f'{datetime.now().strftime(datePattern)[:-3]} Finished')

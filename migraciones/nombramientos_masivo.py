import sys
import os
import pyodbc
import psycopg2
import logging

from dotenv import load_dotenv
from datetime import datetime
from psycopg2.extras import execute_values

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

load_dotenv()

oconnstring = f"DRIVER={os.environ.get('O_DRIVER')};SERVER={os.environ.get('O_SERVER')};DATABASE={os.environ.get('O_DATABASE')};UID={os.environ.get('O_UID')};PWD={os.environ.get('O_PWD')};TrustServerCertificate={os.environ.get('O_TrustServerCertificate')};"
oconn = pyodbc.connect(oconnstring)
print(f"oconn = {oconn}")

dconnstring = f"host={os.environ.get('D_host')} dbname={os.environ.get('D_dbname')} port={os.environ.get('D_port')} user={os.environ.get('D_user')} password={os.environ.get('D_password')}"
dconn = psycopg2.connect(dconnstring)
print(f"dconn = {dconn}")

ocursor = oconn.cursor()
dcursor = dconn.cursor()

ocursor.execute("select n.* from UNAM_Fundanet_DWM.dbo.nombramientos n order by n.identificador asc")

dcursor.execute("select * from public.persona order by 1 asc")
personaDict = {fila[3]:fila[0] for fila in dcursor.fetchall()} # numero_empleado id_persona
print(f"personaDict {len(personaDict)}")

dcursor.execute("SELECT e.id_entidad,e.id_entidad id_entidad FROM public.entidad e ORDER BY 1 ASC")
entidadDict = {fila[0]:fila[1] for fila in dcursor.fetchall()}
print(f"entidadDict {len(entidadDict)} {entidadDict}")

dcursor.execute("select nombre,id_categoria from public.categoria where activo = 'S' order by id_categoria asc")
categoriaDict = {fila[0]: fila[1] for fila in dcursor.fetchall()}
print(f"categoriaDict {len(categoriaDict)} {categoriaDict}")

dcursor.execute("select nombre,id_categoria_especifica from public.categoria_especifica where activo = 'S' order by id_categoria_especifica asc")
categoriaEspecificaDict = {fila[0]: fila[1] for fila in dcursor.fetchall()}
print(f"categoriaEspecificaDict {len(categoriaEspecificaDict)} {categoriaEspecificaDict}")

sql_insert = "INSERT INTO public.nombramiento (id_persona,id_entidad,id_perfil,id_situacion_contractual,id_categoria,id_categoria_especifica,id_dedicacion,hora_semana,fecha_desde,fecha_hasta,codigo_programatico,peso,created_at,updated_at) VALUES %s"
nombramientosList = []
records = []

i = 0
for row in ocursor: # for nombramientos
  nombramientosList.append(row)
  row.CodigoDedicacion = row.CodigoDedicacion.strip() if row.CodigoDedicacion is not None else None 
  record = (
    personaDict.get(row.NumeroEmpleado.strip(), None), # id_persona
    #row.RefEntidad, # id_entidad
    entidadDict.get(row.RefEntidad, None), # id_entidad
    row.CodigoPerfil, # id_perfil
    row.CodigoSituacionContractual, # id_situacion_contractual
    categoriaDict.get(row.Categoria, None), # id_categoria
    categoriaEspecificaDict.get(row.CategoriaEspecifica, None), # id_categoria_especifica
    row.CodigoDedicacion, # id_dedicacion
    row.HorasSemana, # hora_semana
    row.FechaDesde, # fecha_desde
    row.FechaHasta, # fecha_hasta
    row.CodigoProgramatico, # codigo_programatico
    row.Peso, # peso
    row.FechaCreacion, # created_at
    None # updated_at
  )
  records.append(record)
  i = i + 1

print(f"{i} {len(nombramientosList)}")
print(f"{i} {len(records)}")

try:
  execute_values(dcursor,sql_insert,records,page_size=1000)
  dconn.commit()
  print(f"nombramientos insertados {len(records)}")
except Exception as e:
  dconn.rollback()
  print(f"Error en insert masivo: {e}")

ocursor.close()
oconn.close()
dcursor.close()
dconn.close()

print(f"{datetime.now().strftime(datePattern)[:-3]} Finished")
logger.info(f'{datetime.now().strftime(datePattern)[:-3]} Finished')

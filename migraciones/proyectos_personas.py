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

load_dotenv()

oconnstring = f"DRIVER={os.environ.get('O_DRIVER')};SERVER={os.environ.get('O_SERVER')};DATABASE={os.environ.get('O_DATABASE')};UID={os.environ.get('O_UID')};PWD={os.environ.get('O_PWD')};TrustServerCertificate={os.environ.get('O_TrustServerCertificate')};"
oconn = pyodbc.connect(oconnstring)
print(f"oconn = {oconn}")

dconnstring = f"host={os.environ.get('D_host')} dbname={os.environ.get('D_dbname')} port={os.environ.get('D_port')} user={os.environ.get('D_user')} password={os.environ.get('D_password')}"
dconn = psycopg2.connect(dconnstring)
print(f"dconn = {dconn}")

ocursor = oconn.cursor()
dcursor = dconn.cursor()

dcursor.execute("SELECT TRIM(p.codigo) codigo,p.id_proyecto FROM public.proyecto p ORDER BY 1 ASC")
proyectoDict = {fila[0]:fila[1] for fila in dcursor.fetchall()} # codigo id_proyecto
print(f"proyectoDict {len(proyectoDict)}")

dcursor.execute("SELECT TRIM(p.numero_empleado) numero_empleado,p.id_persona FROM public.persona p ORDER BY 1 ASC")
personaDict = {fila[0]:fila[1] for fila in dcursor.fetchall()} # numero_empleado id_persona
print(f"personaDict {len(personaDict)}")

dcursor.execute("SELECT id_tipo_participacion_proyecto,TRIM(nombre) nombre,activo,created_at,updated_at FROM public.tipo_participacion_proyecto WHERE activo = 'S' ORDER BY 1 ASC")
tipoParticipacionProyectoDict = {row[1]:row[0] for row in dcursor.fetchall()}
tipoParticipacionProyectoDictUpper = {k.upper(): v for k, v in tipoParticipacionProyectoDict.items()}
print(f"tipoParticipacionProyectoDictUpper {len(tipoParticipacionProyectoDictUpper)} {tipoParticipacionProyectoDictUpper}")

select = f"SELECT RefPersona,TRIM(pp.NumeroEmpleado) NumeroEmpleado,UPPER(TRIM(pp.NombreCompleto)) NombreCompleto,UPPER(TRIM(pp.TipoParticipacion)) TipoParticipacion,pp.FechaCreacion,TRIM(p.Codigo) Codigo FROM UNAM_Fundanet_DWM.dbo.ProyectosPersonas pp INNER JOIN UNAM_Fundanet_DWM.dbo.Proyectos p ON pp.RefProyecto = p.Identificador ORDER BY pp.RefProyecto ASC"

ocursor.execute(select)
#logger.debug(select)

sql_insert = "INSERT INTO public.proyecto_persona (id_proyecto, id_persona, id_tipo_participacion_proyecto, externo, created_at, updated_at) VALUES %s"

list = [] # ProyectosPersonas list
records = []

i = 0
#j = 0 # estimulos insertados
for row in ocursor: # for ProyectosPersonas
  list.append(row)
  
  if row.NumeroEmpleado is not None:
    id_persona = personaDict.get(row.NumeroEmpleado.strip(), None)
    externo = None
  else:
    id_persona = None
    externo = row.NombreCompleto
  
  try:
    record = (
      #None, # 1 id_proyecto_persona  int4
      proyectoDict.get(row.Codigo, None), # 2 id_proyecto  int4
      id_persona, # 3 id_persona  int4
      tipoParticipacionProyectoDictUpper.get(row.TipoParticipacion, None), # 4 id_tipo_participacion_proyecto  varchar(2)
      externo, # 5 externo  varchar(255)
      row.FechaCreacion, # 6 created_at  date
      None, # 7 updated_at  date
    )
    records.append(record)
  except Exception as e:
    print(f"{i} {row.RefPersona} {e}")
  
  i = i + 1
print(f"{i} {len(list)}")
print(f"{i} {len(records)}")

for i in range(len(list)):
  if i >= 4:
    break
  print(f"{i} {len(list[i])} {list[i]}")
  print(f"{i} {len(records[i])} {records[i]}")
  
  #if list[i].NumeroEmpleado is None:
  #  print(f"{i} {len(list[i])} {list[i]}")
  #  print(f"{i} {len(records[i])} {records[i]}")
  
try:
  execute_values(dcursor,sql_insert,records,page_size=1000)
  dconn.commit()
  print(f"ProyectosPersonas insertados {len(records)}")
except Exception as e:
  dconn.rollback()
  print(f"Error en insert masivo: {e}")

ocursor.close()
oconn.close()
dcursor.close()
dconn.close()

print(f"{datetime.now().strftime(datePattern)[:-3]} Finished")
logger.info(f'{datetime.now().strftime(datePattern)[:-3]} Finished')
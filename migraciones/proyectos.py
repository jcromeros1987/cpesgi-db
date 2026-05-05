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

dcursor.execute("SELECT id_tipo_proyecto,TRIM(nombre) nombre,activo,created_at,updated_at FROM siiapythondb.public.tipo_proyecto WHERE activo = 'S' ORDER BY 1 ASC")
tipoProyectoDict = {row[1]:row[0] for row in dcursor.fetchall()}
tipoProyectoDictUpper = {k.upper(): v for k, v in tipoProyectoDict.items()}
#print(f"tipoProyectoDictUpper {len(tipoProyectoDictUpper)} {tipoProyectoDictUpper}")

dcursor.execute("SELECT TRIM(id_situacion) id_situacion,nombre,activo,created_at,updated_at FROM public.situacion WHERE activo = 'S' ORDER BY 1 ASC")
situacionDict = {row[1]:row[0] for row in dcursor.fetchall()}
situacionDictUpper = {k.upper(): v for k, v in situacionDict.items()}
print(f"situacionDictUpper {len(situacionDictUpper)} {situacionDictUpper}")

dcursor.execute("SELECT id_convocatoria_proyectos,TRIM(nombre),activo,created_at,updated_at FROM public.convocatoria_proyectos WHERE activo = 'S' ORDER BY 1 ASC")
convocatoriaProyectosDict = {row[1]:row[0] for row in dcursor.fetchall()}
convocatoriaProyectosDictUpper = {k.upper(): v for k, v in convocatoriaProyectosDict.items()}
#print(f"convocatoriaProyectosDictUpper {len(convocatoriaProyectosDictUpper)} {convocatoriaProyectosDictUpper}")

dcursor.execute("SELECT id_etapa,TRIM(nombre) nombre,activo,created_at,updated_at FROM public.etapa  WHERE activo = 'S' ORDER BY 1 ASC")
etapaDict = {row[1]:row[0] for row in dcursor.fetchall()}
etapaDictUpper = {k.upper(): v for k, v in etapaDict.items()}
print(f"etapaDictUpper {len(etapaDictUpper)} {etapaDictUpper}")

dcursor.execute("SELECT TRIM(id_procedencia) id_procedencia,TRIM(nombre) nombre,activo,created_at,updated_at FROM public.procedencia WHERE activo = 'S' ORDER BY 1 ASC")
procedenciaDict = {row[1]:row[0] for row in dcursor.fetchall()}
procedenciaDictUpper = {k.upper(): v for k, v in procedenciaDict.items()}
print(f"procedenciaDictUpper {len(procedenciaDictUpper)} {procedenciaDictUpper}")

dcursor.execute("SELECT TRIM(a.nombre),a.id_area FROM public.area a WHERE a.activo = 'S' ORDER BY 1 ASC")
areaDict = {row[0]:row[1] for row in dcursor.fetchall()}
areaDictUpper = {k.upper(): v for k, v in areaDict.items()}
#print(f"areaDictUpper {len(areaDictUpper)} {areaDictUpper}")

dcursor.execute("SELECT id_disciplina,TRIM(nombre),activo,created_at,updated_at FROM public.disciplina WHERE activo = 'S' ORDER BY 1 ASC")
disciplinaDict = {row[1]:row[0] for row in dcursor.fetchall()}
disciplinaDictUpper = {k.upper(): v for k, v in disciplinaDict.items()}
#print(f"disciplinaDictUpper {len(disciplinaDictUpper)} {disciplinaDictUpper}")

dcursor.execute("SELECT id_especialidad,TRIM(nombre) nombre,activo,created_at,updated_at FROM public.especialidad WHERE activo = 'S' ORDER BY 1 ASC")
especialidadDict = {row[1]:row[0] for row in dcursor.fetchall()}
especialidadDictUpper = {k.upper(): v for k, v in especialidadDict.items()}
#print(f"especialidadDictUpper {len(especialidadDictUpper)} {especialidadDictUpper}")

#select = f"SELECT TRIM(Nombre) Nombre,UPPER(TRIM(TipoProyecto)) TipoProyecto,FechaInicio,FechaFin,FechaSituacion,UPPER(TRIM(Convocatoria)) Convocatoria,UPPER(TRIM(Area)) Area,UPPER(TRIM(Disciplina)) Disciplina, UPPER(TRIM(Especialidad)) Especialidad,FechaCreacion,TRIM(Observaciones) Observaciones FROM UNAM_Fundanet_DWM.dbo.Proyectos WHERE CodigoConvocatoria NOT IN (50,51,52,53) ORDER BY Identificador ASC"
#select = f"SELECT TRIM(Nombre) Nombre,UPPER(TRIM(TipoProyecto)) TipoProyecto,FechaInicio,FechaFin,FechaSituacion,UPPER(TRIM(Convocatoria)) Convocatoria,UPPER(TRIM(Procedencia)) Procedencia,UPPER(TRIM(Area)) Area,UPPER(TRIM(Disciplina)) Disciplina, UPPER(TRIM(Especialidad)) Especialidad,FechaCreacion,TRIM(Observaciones) Observaciones FROM UNAM_Fundanet_DWM.dbo.Proyectos WHERE CodigoConvocatoria NOT IN (50,51,52,53) ORDER BY Identificador ASC"
#select = f"SELECT TRIM(Nombre) Nombre,UPPER(TRIM(TipoProyecto)) TipoProyecto,FechaInicio,FechaFin,FechaSituacion,UPPER(TRIM(Convocatoria)) Convocatoria,UPPER(TRIM(Etapa)) Etapa,UPPER(TRIM(Procedencia)) Procedencia,UPPER(TRIM(Area)) Area,UPPER(TRIM(Disciplina)) Disciplina, UPPER(TRIM(Especialidad)) Especialidad,FechaCreacion,TRIM(Observaciones) Observaciones FROM UNAM_Fundanet_DWM.dbo.Proyectos WHERE CodigoConvocatoria NOT IN (50,51,52,53) ORDER BY Identificador ASC"
#select = f"SELECT TRIM(Nombre) Nombre,UPPER(TRIM(TipoProyecto)) TipoProyecto,FechaInicio,FechaFin,UPPER(TRIM(Situacion)) Situacion,FechaSituacion,UPPER(TRIM(Convocatoria)) Convocatoria,UPPER(TRIM(Etapa)) Etapa,UPPER(TRIM(Procedencia)) Procedencia,UPPER(TRIM(Area)) Area,UPPER(TRIM(Disciplina)) Disciplina, UPPER(TRIM(Especialidad)) Especialidad,FechaCreacion,TRIM(Observaciones) Observaciones FROM UNAM_Fundanet_DWM.dbo.Proyectos WHERE CodigoConvocatoria NOT IN (50,51,52,53) ORDER BY Identificador ASC"
select = f"SELECT TRIM(Codigo) Codigo,TRIM(Nombre) Nombre,UPPER(TRIM(TipoProyecto)) TipoProyecto,FechaInicio,FechaFin,UPPER(TRIM(Situacion)) Situacion,FechaSituacion,UPPER(TRIM(Convocatoria)) Convocatoria,UPPER(TRIM(Etapa)) Etapa,UPPER(TRIM(Procedencia)) Procedencia,UPPER(TRIM(Area)) Area,UPPER(TRIM(Disciplina)) Disciplina, UPPER(TRIM(Especialidad)) Especialidad,FechaCreacion,TRIM(Observaciones) Observaciones FROM UNAM_Fundanet_DWM.dbo.Proyectos WHERE CodigoConvocatoria NOT IN (50,51,52,53) ORDER BY Identificador ASC"

ocursor.execute(select)
#logger.debug(select)

sql_insert = "INSERT INTO public.proyecto (id_area,id_tipo_proyecto,id_convocatoria_proyectos,id_procedencia,id_disciplina,id_especialidad,id_etapa,id_situacion,nombre,codigo,fecha_inicio,fecha_fin,observaciones,fecha_situacion,created_at,updated_at) VALUES %s"

list = [] # proyectos list
records = []

i = 0
j = 0 # estimulos insertados
for row in ocursor: # for proyectos
  list.append(row)
  record = (
    areaDictUpper.get(row.Area, None), # 2 id_area
    tipoProyectoDictUpper.get(row.TipoProyecto, None), # 3 id_tipo_proyecto
    convocatoriaProyectosDictUpper.get(row.Convocatoria, None), # 4 id_convocatoria_proyectos
    procedenciaDictUpper.get(row.Procedencia.strip(), None) if row.Procedencia is not None else None, # 5 id_procedencia
    disciplinaDictUpper.get(row.Disciplina, None), # 6 id_disciplina
    especialidadDictUpper.get(row.Especialidad, None), # 7 id_especialidad
    etapaDictUpper.get(row.Etapa.strip(), None) if row.Etapa is not None else None, # 8 id_etapa
    situacionDictUpper.get(row.Situacion.strip(), None) if row.Situacion is not None else None, # 9 id_situacion
    row.Nombre, # 10 nombre
    row.Codigo, # 11 codigo
    row.FechaInicio, # 12 fecha_inicio
    row.FechaFin, # 13 fecha_fin
    row.Observaciones, # 14 observaciones    
    row.FechaSituacion, # 15 fecha_situacion
    row.FechaCreacion, # 16 created_at
    None, # 17 updated_at
  )
  records.append(record)
  i = i + 1

print(f"{i} {len(list)}")
print(f"{i} {len(records)}")

for i in range(len(list)):
  if i >= 4:
    break
  print(f"{i} {len(list[i])} {list[i]}")
  print(f"{i} {len(records[i])} {records[i]}")
  
try:
  execute_values(dcursor,sql_insert,records,page_size=1000)
  dconn.commit()
  print(f"Proyectos insertados {len(records)}")
except Exception as e:
  dconn.rollback()
  print(f"Error en insert masivo: {e}")

ocursor.close()
oconn.close()
dcursor.close()
dconn.close()

print(f"{datetime.now().strftime(datePattern)[:-3]} Finished")
logger.info(f'{datetime.now().strftime(datePattern)[:-3]} Finished')

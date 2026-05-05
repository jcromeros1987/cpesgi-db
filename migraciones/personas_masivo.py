import os
import pyodbc
import psycopg2

from datetime import date
from dotenv import load_dotenv
from datetime import datetime
from psycopg2.extras import execute_values

datePattern = "%Y%m%d_%H%M%S.%f"
print(f"{datetime.now().strftime(datePattern)[:-3]} Started")

load_dotenv()

oconnstring = f"DRIVER={os.environ.get('O_DRIVER')};SERVER={os.environ.get('O_SERVER')};DATABASE={os.environ.get('O_DATABASE')};UID={os.environ.get('O_UID')};PWD={os.environ.get('O_PWD')};TrustServerCertificate={os.environ.get('O_TrustServerCertificate')};"
oconn = pyodbc.connect(oconnstring)
print(f"oconn = {oconn}")

dconnstring = f"host={os.environ.get('D_host')} dbname={os.environ.get('D_dbname')} port={os.environ.get('D_port')} user={os.environ.get('D_user')} password={os.environ.get('D_password')}"
dconn = psycopg2.connect(dconnstring)
print(f"dconn = {dconn}")

ocursor = oconn.cursor()
ocursor.execute("select * from UNAM_Fundanet_DWM.dbo.personas where numeroempleado is not null")

dcursor = dconn.cursor()
dcursor.execute("SELECT TRIM(id_pais) id_pais, iso_3166_a3 FROM public.pais ORDER BY id_pais ASC")
paisDict = {row[0]: row[1] for row in dcursor.fetchall()}
print(f"paisDict {len(paisDict)} : {paisDict}")

dcursor.execute("SELECT codigo_grado_academico, id_grado_academico FROM public.grado_academico")
gradoAcademicoDict = {row[0]: row[1] for row in dcursor.fetchall()}
print(f"gradoAcademicoDict {len(gradoAcademicoDict)} : {gradoAcademicoDict}")

codigoSexoDict = {'F': 'F', 'M': 'M'}
print(f"codigoSexoDict {len(codigoSexoDict)} : {codigoSexoDict}")

sql_insert = "INSERT INTO public.persona (id_pais,id_grado_academico,numero_empleado,apellido_paterno,apellido_materno,nombre,rfc,curp,orcid,cvu,researcherid,scopusid,fundanetid,codigo_sexo,fecha_nacimiento,fecha_alta,antiguedad,created_at,updated_at) VALUES %s"
personaList = []
records = []

i = 0
j = 0 # personas insertadas
for persona in ocursor:
    #if i >= 4:
    #  break
    #print(f"{i} {len(persona)} {persona}")
    personaList.append(persona)

    id_pais = paisDict.get(persona.CodigoNacionalidad.strip() if persona.CodigoNacionalidad is not None else None, None)
    id_pais = persona.CodigoNacionalidad.strip() if id_pais is not None else None
    
    record = (
        id_pais, # id_pais
        gradoAcademicoDict.get(persona.CodigoGradoAcademico, None), # id_grado_academico
        persona.NumeroEmpleado, # numero_empleado
        persona.ApellidoPaterno, # apellido_paterno
        persona.ApellidoMaterno, # apellido_materno
        persona.Nombre, # nombre
        persona.Rfc, # rfc
        persona.Curp, # curp
        persona.Orcid, # orcid
        persona.Cvu, # cvu
        persona.ResearcherId, # researcherid
        persona.ScopusId, # scopusid
        persona.FundanetId, # fundanetid
        codigoSexoDict.get(persona.CodigoGenero, None), # codigo_sexo
        persona.FechaNacimiento, # fecha_nacimiento
        persona.FechaAlta, # fecha_alta
        persona.Antiguedad, # antiguedad
        persona.FechaCreacion, # created_at
        None # updated_at
    )
    records.append(record)
    i = i + 1
    
print(f"{i} {len(personaList)}")
print(f"{i} {len(records)}")

try:
    execute_values(dcursor,sql_insert,records,page_size=1000)
    dconn.commit()
    print(f"personas insertadas {len(records)}")
except Exception as e:
    dconn.rollback()
    print(f"Error en insert masivo: {e}")

ocursor.close()
dcursor.close()
oconn.close()
dconn.close()

print(f"{datetime.now().strftime(datePattern)[:-3]} Finished")
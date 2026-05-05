from mercurial.templatefuncs import if_

odEstimulosDict = { # origin(sql) destination(postgre) dictionary
    "EstimulosCatedra": "Cátedra especial",
    "EstimulosEspeciales": "Estímulo especial",
    "EstimulosEquivalencia": "Estímulo por equivalencia",
    "EstimulosHonorisCausa": "Honoris Causa",
    "EstimulosPaspa": "PASPA",
    "EstimulosPepasig": "PEPASIG",
    "EstimulosPride": "PRIDE",
    "EstimulosPun": "PUN",
    "EstimulosRdunja": "RDUNJA",
    "EstimulosReccat": "RECCAT",
    "EstimulosSnca": "SNCA",
    "EstimulosSni": "SNI"
}

def getDiff(rowArrayA, rowArrayB):
  #print(f"len(rowArrayA) {len(rowArrayA)}")
  #print(f"len(rowArrayB) {len(rowArrayB)}")
  dictB = {}
  for i in range(len(rowArrayB)):
    #print(f"{i} {len(rowArrayB[i])} {rowArrayB[i]}")
    #print(f"{i} {rowArrayB[i][1]}")
    dictB[rowArrayB[i][1]] = rowArrayB[i][0]
  #print(f"dictB {len(dictB)} {dictB}")
  print(f"dictB {len(dictB)}")
  i = 0
  for i in range(len(rowArrayA)):
    if dictB.get(rowArrayA[i][1], None) is None:
      print(f"{i} {len(rowArrayA[i])} {rowArrayA[i]} {dictB.get(rowArrayA[i][1], None)}")
  
  

# get Origin Catalog
def getOCatalog(dstDict, cDict, cursor):
  #print(f"dstDict {dstDict}")
  #print(f"cDict {cDict}")
  database = dstDict.get("database", None)
  schema = dstDict.get("schema", None)
  table = dstDict.get("table", None)
  
  column1_name = cDict.get("column1_name", None)
  column1_dataType = cDict.get("column1_dataType", None)
  column1_cast = cDict.get("column1_cast", None)
  column2_name = cDict.get("column2_name", None)
  column2_dataType = cDict.get("column2_dataType", None)
  column2_cast = cDict.get("column2_cast", None)
  
  if column1_cast == "int":
    select = f"SELECT CAST(TRIM({column1_name}) AS INT) {column1_name},TRIM({column2_name}) {column2_name},COUNT(*) Count FROM {database}.{schema}.{table} GROUP BY {column1_name},{column2_name} ORDER BY 1,2 ASC" 
  else:
    select = f"SELECT TRIM({column1_name}) {column1_name},TRIM({column2_name}) {column2_name},COUNT(*) Count FROM {database}.{schema}.{table} GROUP BY {column1_name},{column2_name} ORDER BY 1,2 ASC"
  
  print(f"cselect = {select}")
  cursor.execute(select)
  
  rowArray = []
  i = 0
  for row in cursor:
    #print(f"{i} {len(row)} {row}")
    rowArray.append(row)
    i = i + 1
  #print(f"{i} {len(rowArray)}")
  
  return rowArray 

# get Destination Catalog
def getDCatalog(dstDict, cDict, cursor):
  #print(f"dstDict {dstDict}")
  #print(f"cDict {cDict}")
  database = dstDict.get("database", None)
  schema = dstDict.get("schema", None)
  table = dstDict.get("table", None)
  
  column1_name = cDict.get("column1_name", None)
  #column1_dataType = cDict.get("column1_dataType", None)
  #column1_cast = cDict.get("column1_cast", None)
  #column2_name = cDict.get("column2_name", None)
  #column2_dataType = cDict.get("column2_dataType", None)
  #column2_cast = cDict.get("column2_cast", None)

  select = f"SELECT {column1_name},TRIM(nombre) nombre,activo,created_at,updated_at FROM {database}.{schema}.{table} WHERE activo = 'S' ORDER BY 1 ASC"
  #select = f"SELECT CAST(TRIM({column1_name}) AS INT) {column1_name},TRIM({column2_name}) {column2_name},COUNT(*) Count FROM {database}.{schema}.{table} GROUP BY {column1_name},{column2_name} ORDER BY 1,2 ASC"

  print(f"cselect = {select}")
  cursor.execute(select)
  
  rowArray = []
  i = 0
  for row in cursor:
    #print(f"{i} {len(row)} {row}")
    rowArray.append(row)
    i = i + 1
  #print(f"{i} {len(rowArray)}")
  
  return rowArray
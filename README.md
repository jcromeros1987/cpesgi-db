# SIIA Integrado - Base de datos con Docker



Este entorno levanta PostgreSQL y en la primera inicializacion crea la base y carga los scripts de `databases/` en orden.



## Levantar solo la base de datos



```bash

docker compose up -d

```



Esto hace:



- Levanta Postgres (`siia-db`).

- En la primera inicializacion del volumen, ejecuta en orden:

  1. `databases/siiapythondb.sql`

  2. `databases/siiapythondb.publicaciones.sql`

  3. `docker/init/02-create-app-user.sql` (rol `python` y permisos en `public`; debe ir **antes** de `sidea.sql` porque ese script hace `GRANT ... TO python`)

  4. `databases/siiapythondb.sidea.sql`



No se ejecutan migraciones Python automaticamente: debes lanzarlas a mano cuando la base este lista (ver siguiente seccion).



## Verificar que la base esta lista



```bash

docker compose logs -f postgres

```



Cuando aparezca `database system is ready to accept connections`, puedes conectar o correr migraciones.



## Migraciones manuales (desde la terminal)



Una vez creada la base y cargados los SQL iniciales, ejecuta los scripts de `migraciones/` cuando tu quieras.



Desde la raiz del proyecto (`SIIA Integrado`), primero construye la imagen de Python (una vez; vuelve a ejecutar el `docker build` si cambias `migraciones/` o `requirements.txt`):



```bash

docker build -f Dockerfile.python-runner -t siia-migraciones .

```

```bash

python ejecutar_migraciones.py

```

## Notas importantes

- Los scripts de `docker-entrypoint-initdb.d` se ejecutan solo en la primera inicializacion del volumen.

- Si necesitas reconstruir desde cero (volver a correr el SQL):  

  `docker compose down -v` y luego `docker compose up -d`.



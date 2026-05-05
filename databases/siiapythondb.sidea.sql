CREATE SCHEMA sidea;
ALTER SCHEMA sidea OWNER TO pg_database_owner;
COMMENT ON SCHEMA sidea IS 'standard sidea schema';

DROP COLLATION IF EXISTS Traditional_Spanish_100_CI_AI;
CREATE COLLATION Traditional_Spanish_100_CI_AI (
    PROVIDER = 'icu',
    LOCALE = 'es-ES-u-ks-level1',
    DETERMINISTIC = FALSE
);

DROP TABLE IF EXISTS sidea.CatalogoCarreras;
CREATE TABLE sidea.CatalogoCarreras (
	ClaveCarrera int NOT NULL,
	ClaveSistema int NOT NULL,
	NombreCarrera varchar(150) COLLATE Traditional_Spanish_100_CI_AI NOT NULL,
	CodigoSubsistema int NULL,
	CONSTRAINT PK__Catalogo__01E1CF0EA1E656E1 PRIMARY KEY (ClaveCarrera,ClaveSistema)
);

DROP TABLE IF EXISTS sidea.PosgradoPlantel;
CREATE TABLE sidea.PosgradoPlantel (
	ClavePosgrado varchar(20) COLLATE Traditional_Spanish_100_CI_AI NOT NULL,
	ClaveEntidad int NOT NULL
);

ALTER TABLE ONLY sidea.PosgradoPlantel ADD CONSTRAINT PosgradoPlantel_id_entidad_fkey FOREIGN KEY (ClaveEntidad) REFERENCES public.entidad(id_entidad) NOT VALID;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA sidea TO python;

INSERT INTO siiapythondb.sidea.posgradoplantel (claveposgrado,claveentidad) VALUES('E0121003216ESC',335);

SELECT pp.*,e.* FROM siiapythondb.sidea.posgradoplantel pp INNER JOIN siiapythondb.public.entidad e ON pp.claveentidad = e.id_entidad;

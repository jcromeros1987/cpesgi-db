--
-- PostgreSQL database dump
--

-- Dumped from database version 17.2 (Debian 17.2-1.pgdg120+1)
-- Dumped by pg_dump version 17.2 (Debian 17.2-1.pgdg120+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

-- CREATE SCHEMA public;
-- ALTER SCHEMA public OWNER TO pg_database_owner;
-- -- TOC entry 4204 (class 0 OID 0)
-- -- Dependencies: 5
-- -- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
-- COMMENT ON SCHEMA public IS 'standard public schema';

--
-- Name: alcance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alcance (
    id_alcance character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    verificacion character varying(2),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.alcance OWNER TO postgres;

--
-- Name: TABLE alcance; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.alcance IS 'Catálogo de los diferentes alcances relacionados a las obras/revistas.';


--
-- Name: COLUMN alcance.id_alcance; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.id_alcance IS 'Identificador único de alcance.';


--
-- Name: COLUMN alcance.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.nombre IS 'Nombres de los diferentes valores de que puede tener el catálogo.';


--
-- Name: COLUMN alcance.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN alcance.verificacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.verificacion IS 'Dato que indica si el registro del catálogo es de una revista o obra, representado por "R" para "revista", "O" para "obra" y "RO" para "revistas y obras".';


--
-- Name: COLUMN alcance.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN alcance.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: alcance_reportes_tecnicos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alcance_reportes_tecnicos (
    id_alcance_reportes_tecnicos character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.alcance_reportes_tecnicos OWNER TO postgres;

--
-- Name: TABLE alcance_reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.alcance_reportes_tecnicos IS 'Catálogo de la tabla alcance_reportes_tecnicos.';


--
-- Name: COLUMN alcance_reportes_tecnicos.id_alcance_reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance_reportes_tecnicos.id_alcance_reportes_tecnicos IS 'Identificador único de la tabla alcance_reportes_tecnicos.';


--
-- Name: COLUMN alcance_reportes_tecnicos.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance_reportes_tecnicos.nombre IS 'Nombres de los diferentes valores de que puede tener el catálogo.';


--
-- Name: COLUMN alcance_reportes_tecnicos.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance_reportes_tecnicos.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN alcance_reportes_tecnicos.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance_reportes_tecnicos.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN alcance_reportes_tecnicos.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alcance_reportes_tecnicos.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: alumno; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno (
    numero_cuenta_alumno character varying(25) NOT NULL,
    nombre character varying(100),
    primer_apellido character varying(255),
    segundo_apellido character varying(255),
    created_at date,
    updated_at date
);


ALTER TABLE public.alumno OWNER TO postgres;

--
-- Name: TABLE alumno; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.alumno IS 'Tabla que resguarda los datos de los alumnos.';


--
-- Name: COLUMN alumno.numero_cuenta_alumno; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.numero_cuenta_alumno IS 'Identificador único de alumnos, este es el número de cuenta del alumno.';


--
-- Name: COLUMN alumno.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.nombre IS 'Nombre del alumno.';


--
-- Name: COLUMN alumno.primer_apellido; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.primer_apellido IS 'Primer apellido del alumno.';


--
-- Name: COLUMN alumno.segundo_apellido; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.segundo_apellido IS 'Segundo apellido del alumno.';


--
-- Name: COLUMN alumno.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN alumno.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alumno.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: ambito; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ambito (
    id_ambito character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.ambito OWNER TO postgres;

--
-- Name: TABLE ambito; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.ambito IS 'Catálogo de los diferentes ámbitos de las obras.';


--
-- Name: COLUMN ambito.id_ambito; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ambito.id_ambito IS 'Identificador único del ámbito.';


--
-- Name: COLUMN ambito.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ambito.nombre IS 'Nombre de los ámbitos que están relacionados a las obras.';


--
-- Name: COLUMN ambito.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ambito.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN ambito.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ambito.created_at IS 'Fecha y hora de creación del registro';


--
-- Name: COLUMN ambito.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.ambito.updated_at IS 'Fecha y hora de última modificación del registro';


--
-- Name: area; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.area (
    id_area integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.area OWNER TO postgres;

--
-- Name: TABLE area; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.area IS 'Catálogo de las diferentes áreas.';


--
-- Name: COLUMN area.id_area; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.area.id_area IS 'Identificador único del área.';


--
-- Name: COLUMN area.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.area.nombre IS 'Nombres de los diferentes valores en el catálogo de área.';


--
-- Name: COLUMN area.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.area.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN area.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.area.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN area.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.area.updated_at IS 'Fecha y hora de última modificación del registro.';


ALTER TABLE public.area ALTER COLUMN id_area ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.area_id_area_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

--
-- Name: calidad_de_publicaciones_autores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calidad_de_publicaciones_autores (
    id_calidad_de_publicaciones_autores character varying(3) NOT NULL,
    nombre character varying(100),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.calidad_de_publicaciones_autores OWNER TO postgres;

--
-- Name: TABLE calidad_de_publicaciones_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.calidad_de_publicaciones_autores IS 'Catálogo de las opciones de calidad con respecto a la tabla publicaciones_autores.';


--
-- Name: COLUMN calidad_de_publicaciones_autores.id_calidad_de_publicaciones_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_publicaciones_autores.id_calidad_de_publicaciones_autores IS 'Identificador único de la tabla calidad de publicaciones_autores.';


--
-- Name: COLUMN calidad_de_publicaciones_autores.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_publicaciones_autores.nombre IS 'Nombres de los diferentes valores de que puede tener el catálogo.';


--
-- Name: COLUMN calidad_de_publicaciones_autores.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_publicaciones_autores.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN calidad_de_publicaciones_autores.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_publicaciones_autores.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN calidad_de_publicaciones_autores.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_publicaciones_autores.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: calidad_de_reportes_autores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calidad_de_reportes_autores (
    id_calidad_de_reportes_autores character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.calidad_de_reportes_autores OWNER TO postgres;

--
-- Name: TABLE calidad_de_reportes_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.calidad_de_reportes_autores IS 'Catálogo de las opciones de calidad con respecto a la tabla reportes_autores.';


--
-- Name: COLUMN calidad_de_reportes_autores.id_calidad_de_reportes_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_reportes_autores.id_calidad_de_reportes_autores IS 'Identificador único de la tabla calidad_de_reportes_autores.';


--
-- Name: COLUMN calidad_de_reportes_autores.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_reportes_autores.nombre IS 'Nombres de los diferentes valores de que puede tener el catálogo.';


--
-- Name: COLUMN calidad_de_reportes_autores.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_reportes_autores.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN calidad_de_reportes_autores.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_reportes_autores.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN calidad_de_reportes_autores.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_reportes_autores.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: calidad_de_tesis_participantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calidad_de_tesis_participantes (
    id_calidad_de_tesis_participantes character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.calidad_de_tesis_participantes OWNER TO postgres;

--
-- Name: TABLE calidad_de_tesis_participantes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.calidad_de_tesis_participantes IS 'Catálogo de las opciones de calidad con respecto a la tabla tesis_participantes.';


--
-- Name: COLUMN calidad_de_tesis_participantes.id_calidad_de_tesis_participantes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_tesis_participantes.id_calidad_de_tesis_participantes IS 'Identificador único de la tabla calidad de tesis_participantes.';


--
-- Name: COLUMN calidad_de_tesis_participantes.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_tesis_participantes.nombre IS 'Nombres de los diferentes valores de que puede tener el catálogo.';


--
-- Name: COLUMN calidad_de_tesis_participantes.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_tesis_participantes.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN calidad_de_tesis_participantes.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_tesis_participantes.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN calidad_de_tesis_participantes.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.calidad_de_tesis_participantes.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria (
    id_categoria character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.categoria OWNER TO postgres;

--
-- Name: TABLE categoria; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.categoria IS 'Catálogo de categorías.';


--
-- Name: COLUMN categoria.id_categoria; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria.id_categoria IS 'Identificador único de categoría, representado con 3 caracteres.';


--
-- Name: COLUMN categoria.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria.nombre IS 'Nombre de la categoría.';


--
-- Name: COLUMN categoria.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN categoria.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN categoria.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: categoria_especifica; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria_especifica (
    id_categoria_especifica character varying(4) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.categoria_especifica OWNER TO postgres;

--
-- Name: TABLE categoria_especifica; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.categoria_especifica IS 'Catálogo de categorías específicas.';


--
-- Name: COLUMN categoria_especifica.id_categoria_especifica; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria_especifica.id_categoria_especifica IS 'Identificador único de categorías específicas, representado con 4 caracteres.';


--
-- Name: COLUMN categoria_especifica.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria_especifica.nombre IS 'Nombre de la categoría específica.';


--
-- Name: COLUMN categoria_especifica.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria_especifica.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN categoria_especifica.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria_especifica.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN categoria_especifica.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.categoria_especifica.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: clase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clase (
    id_clase character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.clase OWNER TO postgres;

--
-- Name: TABLE clase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.clase IS 'Catálogo de las clases.';


--
-- Name: COLUMN clase.id_clase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.clase.id_clase IS 'Identificador único de clase.';


--
-- Name: COLUMN clase.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.clase.nombre IS 'Nombre de las diferentes clases.';


--
-- Name: COLUMN clase.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.clase.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN clase.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.clase.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN clase.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.clase.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: convocatoria_estimulos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.convocatoria_estimulos (
    id_convocatoria_estimulos character varying(2) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    updated_at date,
    created_at date
);


ALTER TABLE public.convocatoria_estimulos OWNER TO postgres;

--
-- Name: TABLE convocatoria_estimulos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.convocatoria_estimulos IS 'Catálogo de los tipos de convocatoria de los estímulos tipo PASPA.';


--
-- Name: COLUMN convocatoria_estimulos.id_convocatoria_estimulos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_estimulos.id_convocatoria_estimulos IS 'Identificador único de convocatoria estímulos.';


--
-- Name: COLUMN convocatoria_estimulos.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_estimulos.nombre IS 'Nombre de la convocatoria.';


--
-- Name: COLUMN convocatoria_estimulos.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_estimulos.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN convocatoria_estimulos.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_estimulos.updated_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN convocatoria_estimulos.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_estimulos.created_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: convocatoria_proyectos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.convocatoria_proyectos (
    id_convocatoria_proyectos integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.convocatoria_proyectos OWNER TO postgres;

--
-- Name: TABLE convocatoria_proyectos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.convocatoria_proyectos IS 'catalogo de las convocatorias de los proyectos';


--
-- Name: COLUMN convocatoria_proyectos.id_convocatoria_proyectos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_proyectos.id_convocatoria_proyectos IS 'Identificador único de la convocatoria proyectos.';


--
-- Name: COLUMN convocatoria_proyectos.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_proyectos.nombre IS 'Nombre de la convocatoria.';


--
-- Name: COLUMN convocatoria_proyectos.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_proyectos.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN convocatoria_proyectos.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_proyectos.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN convocatoria_proyectos.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.convocatoria_proyectos.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.convocatoria_proyectos ALTER COLUMN id_convocatoria_proyectos ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.convocatoria_proyectos_id_convocatoria_proyectos_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

--
-- Name: coordinacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coordinacion (
    id_coordinacion character varying(3) NOT NULL,
    nombre character varying(100),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.coordinacion OWNER TO postgres;

--
-- Name: TABLE coordinacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.coordinacion IS 'Catálogo de las coordinaciones.';


--
-- Name: COLUMN coordinacion.id_coordinacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.coordinacion.id_coordinacion IS 'Identificador único de coordinación, representado por 3 caracteres (ejemplo: BAC para bachillerado).';


--
-- Name: COLUMN coordinacion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.coordinacion.nombre IS 'Nombre del tipo de coordinación.';


--
-- Name: COLUMN coordinacion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.coordinacion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN coordinacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.coordinacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN coordinacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.coordinacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: dedicacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dedicacion (
    id_dedicacion character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.dedicacion OWNER TO postgres;

--
-- Name: TABLE dedicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.dedicacion IS 'Catálogo de dedicaciones.';


--
-- Name: COLUMN dedicacion.id_dedicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dedicacion.id_dedicacion IS 'Identificador único de dedicaciones, representado con 3 caracteres.';


--
-- Name: COLUMN dedicacion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dedicacion.nombre IS 'Nombre del tipo de dedicación.';


--
-- Name: COLUMN dedicacion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dedicacion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN dedicacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dedicacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN dedicacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dedicacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: disciplina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disciplina (
    id_disciplina integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.disciplina OWNER TO postgres;

--
-- Name: TABLE disciplina; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.disciplina IS 'Catálogo que resguarda las diferentes disciplinas.';


--
-- Name: COLUMN disciplina.id_disciplina; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.disciplina.id_disciplina IS 'Identificador único de la disciplina.';


--
-- Name: COLUMN disciplina.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.disciplina.nombre IS 'Nombre de los diferentes valores de disciplina.';


--
-- Name: COLUMN disciplina.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.disciplina.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN disciplina.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.disciplina.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN disciplina.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.disciplina.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.disciplina ALTER COLUMN id_disciplina ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.disciplina_id_disciplina_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

--
-- Name: docencia_impartida; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.docencia_impartida (
    id_docencia_impartida integer NOT NULL,
    id_nivel_titulacion character varying(3),
    id_entidad integer,
    id_programa_posgrados integer,
    id_asignatura_en_origen character varying(20),
    codigo_grupo character varying(20),
    numero_alumnos integer,
    codigo_plan_estudios character varying(11),
    nombre_plan_estudios character varying(255),
    codigo_asignatura character varying(18),
    nombre_asignatura character varying(255),
    nombre_externo character varying(255),
    created_at date NOT NULL,
    updated_at date,
    codigo_programa character varying(18),
    nombre_programa character varying(255)
);


ALTER TABLE public.docencia_impartida OWNER TO postgres;

--
-- Name: TABLE docencia_impartida; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.docencia_impartida IS 'Docencia Impartida por los académicos de la UNAM';


--
-- Name: COLUMN docencia_impartida.id_docencia_impartida; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.id_docencia_impartida IS 'Identificador único de docencia impartida, representado por números enteros.';


--
-- Name: COLUMN docencia_impartida.id_nivel_titulacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.id_nivel_titulacion IS 'Identificación única de nivel de titulación, representada por 3 caracteres (por ejemplo: **005** para doctorado, **075** para bachillerato, etc.).';


--
-- Name: COLUMN docencia_impartida.id_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.id_entidad IS 'Identificador único de entidad, representado con enteros.';


--
-- Name: COLUMN docencia_impartida.id_programa_posgrados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.id_programa_posgrados IS 'Identificador único del programa de posgrados relacionado con los estudios tutelados y docencia impartida.';


--
-- Name: COLUMN docencia_impartida.id_asignatura_en_origen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.id_asignatura_en_origen IS 'Identificador único de asignatura en origen.';


--
-- Name: COLUMN docencia_impartida.codigo_grupo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.codigo_grupo IS 'Código único de los grupos, representado por 20 caracteres.';


--
-- Name: COLUMN docencia_impartida.numero_alumnos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.numero_alumnos IS 'Cantidad de alumnos relacionados a los grupos, representado por números enteros.';


--
-- Name: COLUMN docencia_impartida.codigo_plan_estudios; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.codigo_plan_estudios IS 'Código del plan de estudios, en caso de ser requerido.';


--
-- Name: COLUMN docencia_impartida.nombre_plan_estudios; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.nombre_plan_estudios IS 'Nombre del plan de estudios, relacionado con el código del plan de estudios.';


--
-- Name: COLUMN docencia_impartida.codigo_asignatura; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.codigo_asignatura IS 'Código de la asignatura, en caso de ser requerido.';


--
-- Name: COLUMN docencia_impartida.nombre_asignatura; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.nombre_asignatura IS 'Nombre de la asignatura, relacionado con el código de la asignatura.';


--
-- Name: COLUMN docencia_impartida.nombre_externo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.nombre_externo IS 'Nombre Completo de la persona, en caso de que el mismo no forme parte de la UNAM.';


--
-- Name: COLUMN docencia_impartida.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN docencia_impartida.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: docencia_impartida_id_docencia_impartida_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.docencia_impartida ALTER COLUMN id_docencia_impartida ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.docencia_impartida_id_docencia_impartida_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: docencia_impartida_profesor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.docencia_impartida_profesor (
    id_docencia_impartida_profesor integer NOT NULL,
    id_persona integer NOT NULL,
    id_docencia_impartida integer NOT NULL,
    fecha_desde date,
    fecha_hasta date,
    periodo_imparte character varying(60),
    created_at date,
    updated_at date
);


ALTER TABLE public.docencia_impartida_profesor OWNER TO postgres;

--
-- Name: TABLE docencia_impartida_profesor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.docencia_impartida_profesor IS 'Tabla intermedia entre persona y docencia impartida.';


--
-- Name: COLUMN docencia_impartida_profesor.id_docencia_impartida_profesor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.id_docencia_impartida_profesor IS 'Identificador único de docencia impartida por el profesor.';


--
-- Name: COLUMN docencia_impartida_profesor.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN docencia_impartida_profesor.id_docencia_impartida; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.id_docencia_impartida IS 'Identificador único de docencia impartida, representado por números enteros.';


--
-- Name: COLUMN docencia_impartida_profesor.fecha_desde; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.fecha_desde IS 'Fecha desde la que se hizo el registro.';


--
-- Name: COLUMN docencia_impartida_profesor.fecha_hasta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.fecha_hasta IS 'Fecha hasta la que se hizo el registro.';


--
-- Name: COLUMN docencia_impartida_profesor.periodo_imparte; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.periodo_imparte IS 'Período desde que se imparte la materia.';


--
-- Name: COLUMN docencia_impartida_profesor.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN docencia_impartida_profesor.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.docencia_impartida_profesor.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: docencia_impartida_profesor_id_docencia_impartida_profesor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.docencia_impartida_profesor ALTER COLUMN id_docencia_impartida_profesor ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.docencia_impartida_profesor_id_docencia_impartida_profesor_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: entidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entidad (
    id_entidad integer NOT NULL,
    id_coordinacion character varying(3),
    id_tipo_entidad character varying(1) NOT NULL,
    codigo character varying(20),
    nombre character varying(200),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.entidad OWNER TO postgres;

--
-- Name: TABLE entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.entidad IS 'Catálogo de entidades de la UNAM.';


--
-- Name: COLUMN entidad.id_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.id_entidad IS 'Identificador único de entidades, representado por números enteros.';


--
-- Name: COLUMN entidad.id_coordinacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.id_coordinacion IS 'Identificador único de coordinación, representado por 3 caracteres (ejemplo: BAC para bachillerado).';


--
-- Name: COLUMN entidad.id_tipo_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.id_tipo_entidad IS 'Identificador único del tipo de entidad, representado por 1 carácter (por ejemplo: **C** para centro o **E** para escuela).';


--
-- Name: COLUMN entidad.codigo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.codigo IS 'Código de 20 caracteres relacionado a las entidades.';


--
-- Name: COLUMN entidad.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.nombre IS 'Nombre de la entidad.';


--
-- Name: COLUMN entidad.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN entidad.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN entidad.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: entidad_destino; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entidad_destino (
    id_entidad_destino integer NOT NULL,
    nombre character varying(100),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.entidad_destino OWNER TO postgres;

--
-- Name: TABLE entidad_destino; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.entidad_destino IS 'Catálogo de las entidades destino (este catálogo es para EstímulosPaspa).';


--
-- Name: COLUMN entidad_destino.id_entidad_destino; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_destino.id_entidad_destino IS 'Código de la entidad destino relacionada con el estímulo, representado con 20 caracteres.(NOTA: Estímulos PASPA).';


--
-- Name: COLUMN entidad_destino.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_destino.nombre IS 'Nombre de la entidad destino.';


--
-- Name: COLUMN entidad_destino.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_destino.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN entidad_destino.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_destino.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN entidad_destino.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_destino.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.entidad_destino ALTER COLUMN id_entidad_destino ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.entidad_destino_id_entidad_destino_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: entidad_id_entidad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.entidad ALTER COLUMN id_entidad ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.entidad_id_entidad_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: entidad_solicita; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entidad_solicita (
    id_entidad_solicita character varying(18) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.entidad_solicita OWNER TO postgres;

--
-- Name: TABLE entidad_solicita; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.entidad_solicita IS 'catalogo relacionado a lasentidades solicita';


--
-- Name: COLUMN entidad_solicita.id_entidad_solicita; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_solicita.id_entidad_solicita IS 'Identificador único de entidad solicitada.';


--
-- Name: COLUMN entidad_solicita.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_solicita.nombre IS 'Nombres relacionados con las entidades solicitadas.';


--
-- Name: COLUMN entidad_solicita.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_solicita.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN entidad_solicita.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_solicita.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN entidad_solicita.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.entidad_solicita.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: especialidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.especialidad (
    id_especialidad integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.especialidad OWNER TO postgres;

--
-- Name: TABLE especialidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.especialidad IS 'Catálogo de las diferentes especialidades.';


--
-- Name: COLUMN especialidad.id_especialidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.especialidad.id_especialidad IS 'Identificador único de la especialidad.';


--
-- Name: COLUMN especialidad.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.especialidad.nombre IS 'Nombre de los diferentes valores de las especialidades.';


--
-- Name: COLUMN especialidad.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.especialidad.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN especialidad.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.especialidad.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN especialidad.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.especialidad.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.especialidad ALTER COLUMN id_especialidad ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.especialidad_id_especialidad_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

--
-- Name: estado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado (
    id_estado character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.estado OWNER TO postgres;

--
-- Name: TABLE estado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.estado IS 'Catálogo de estados (este catálogo está relacionado con las publicaciones de revistas).';


--
-- Name: COLUMN estado.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estado.nombre IS 'Nombre de los diferentes estados.';


--
-- Name: COLUMN estado.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estado.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN estado.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estado.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN estado.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estado.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: estado_tarea_carga; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_tarea_carga (
    id_estado_carga integer NOT NULL,
    descripcion character varying
);


ALTER TABLE public.estado_tarea_carga OWNER TO postgres;

--
-- Name: TABLE estado_tarea_carga; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.estado_tarea_carga IS 'Catalogo con los posibles estados de carga';


--
-- Name: estado_tarea_carga_id_estado_carga_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.estado_tarea_carga ALTER COLUMN id_estado_carga ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estado_tarea_carga_id_estado_carga_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: estimulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estimulo (
    id_estimulo integer NOT NULL,
    id_estimulo_otorgado integer NOT NULL,
    id_persona integer NOT NULL,
    id_pais character varying(3),
    id_entidad_destino integer,
    id_convocatoria_estimulos character varying(2),
    dependencia character varying(1000),
    id_gran_area integer,
    id_area integer,
    numero_horas_semana integer,
    fecha_desde date,
    fecha_hasta date,
    entidad_destino character varying(1000),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.estimulo OWNER TO postgres;

--
-- Name: TABLE estimulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.estimulo IS 'Esta tabla contiene las opciones de los estímulos recibidos por los académicos.';


--
-- Name: COLUMN estimulo.id_estimulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_estimulo IS 'Identificador único de estímulo, representado por números enteros.';


--
-- Name: COLUMN estimulo.id_estimulo_otorgado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_estimulo_otorgado IS 'Identificador único de los estímulos otorgados, representado por números enteros.';


--
-- Name: COLUMN estimulo.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN estimulo.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_pais IS 'Código del país destino que está relacionado al estímulo, representado con 3 caracteres.(NOTA: Estímulos PASPA).';


--
-- Name: COLUMN estimulo.id_entidad_destino; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_entidad_destino IS 'Código de la entidad destino relacionada con el estímulo, representado con 20 caracteres.(NOTA: Estímulos PASPA).';


--
-- Name: COLUMN estimulo.id_convocatoria_estimulos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_convocatoria_estimulos IS 'Identificador único de convocatoria estímulos.';


--
-- Name: COLUMN estimulo.dependencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.dependencia IS 'Dependencia del estímulo (NOTA: ESTE DATO SOLO ES PARA Estímulos Cátedra y Estímulos Especiales).';


--
-- Name: COLUMN estimulo.gran_area; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_gran_area IS 'Dato desconocido (NOTA: ESTE DATO ES PARA Estímulos Honoris Causa y Estímulos PASPA).';


--
-- Name: COLUMN estimulo.area; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.id_area IS 'Dato desconocido (NOTA: ESTE DATO ES PARA Estímulos PASPA).';


--
-- Name: COLUMN estimulo.numero_horas_semana; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.numero_horas_semana IS 'Número de horas trabajadas relacionadas con el estímulo (NOTA: Estímulos Pepasig).';


--
-- Name: COLUMN estimulo.fecha_desde; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.fecha_desde IS 'La fecha en la que comienza a disfrutar del estímulo';


--
-- Name: COLUMN estimulo.fecha_hasta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.fecha_hasta IS 'La fecha en la que termina de disfrutar del estímulo.';


--
-- Name: COLUMN estimulo.entidad_destino; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.entidad_destino IS 'Campo del nombre de la entidad fuera de la UNAM que está relacionado con PASPA.';


--
-- Name: COLUMN estimulo.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN estimulo.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: estimulo_id_estimulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.estimulo ALTER COLUMN id_estimulo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estimulo_id_estimulo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: estimulo_otorgado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estimulo_otorgado (
    id_estimulo_otorgado integer NOT NULL,
    id_tipo_estimulo integer NOT NULL,
    codigo_estimulo_otorgado character varying(10),
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.estimulo_otorgado OWNER TO postgres;

--
-- Name: TABLE estimulo_otorgado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.estimulo_otorgado IS 'Catálogo de los estímulos otorgados.';


--
-- Name: COLUMN estimulo_otorgado.id_estimulo_otorgado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.id_estimulo_otorgado IS 'Identificador único de los estímulos otorgados, representado por números enteros.';


--
-- Name: COLUMN estimulo_otorgado.id_tipo_estimulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.id_tipo_estimulo IS 'Identificador único del tipo de estímulo, representado por números enteros.';


--
-- Name: COLUMN estimulo_otorgado.codigo_estimulo_otorgado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.codigo_estimulo_otorgado IS 'Código del estímulo otorgado.';


--
-- Name: COLUMN estimulo_otorgado.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.nombre IS 'Nombre del estímulo otorgado.';


--
-- Name: COLUMN estimulo_otorgado.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN estimulo_otorgado.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN estimulo_otorgado.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estimulo_otorgado.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: estimulo_otorgado_id_estimulo_otorgado_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.estimulo_otorgado ALTER COLUMN id_estimulo_otorgado ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estimulo_otorgado_id_estimulo_otorgado_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: estudios_tutelados; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estudios_tutelados (
    id_persona integer NOT NULL,
    id_programa_posgrados integer NOT NULL,
    numero_cuenta_alumno character varying(25) NOT NULL,
    clave_semestre_actual character varying(255) NOT NULL,
    id_nivel_titulacion character varying(3) NOT NULL,
    tipo_participacion character varying(30) NOT NULL,
    tiempo_dedicacion integer NOT NULL,
    entidad character varying(20),
    nombre_plan_estudios character varying(255) NOT NULL,
    clave_generacion character varying(255) NOT NULL,
    fecha_inicio integer NOT NULL,
    fecha_fin integer NOT NULL,
    created_at date,
    updated_at date
);


ALTER TABLE public.estudios_tutelados OWNER TO postgres;

--
-- Name: TABLE estudios_tutelados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.estudios_tutelados IS 'Tabla que resguarda los datos de estudios tutelados.';


--
-- Name: COLUMN estudios_tutelados.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.id_persona IS 'Identificador único de personas, representado por números enteros. En estudios tutelados, actúa como parte de la clave primaria compuesta junto con el número de cuenta de la tabla alumnos y también con la clave_semestre_actual.';


--
-- Name: COLUMN estudios_tutelados.id_programa_posgrados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.id_programa_posgrados IS 'Identificador único del programa de posgrados relacionado con los estudios tutelados y docencia impartida.';


--
-- Name: COLUMN estudios_tutelados.numero_cuenta_alumno; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.numero_cuenta_alumno IS 'Identificador único de alumnos, este es el número de cuenta del alumno. En estudios tutelados, actúa como parte de la clave primaria compuesta junto con el id_personas de la tabla de personas y también con la clave_semestre_actual.';


--
-- Name: COLUMN estudios_tutelados.clave_semestre_actual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.clave_semestre_actual IS 'Identificador único de clave del semestre actual, este forma la clave primaria compuesta junto con id_personas y número_cuenta_alumno.';


--
-- Name: COLUMN estudios_tutelados.id_nivel_titulacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.id_nivel_titulacion IS 'Identificador único del nivel de la titulación relacionada con la persona.';


--
-- Name: COLUMN estudios_tutelados.tipo_participacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.tipo_participacion IS 'Tipo de la participación relacionada con estudios tutelados.';


--
-- Name: COLUMN estudios_tutelados.tiempo_dedicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.tiempo_dedicacion IS 'Tiempo de la dedicación relacionada a los estudios tutelados, se representa con números enteros que representan las horas.';


--
-- Name: COLUMN estudios_tutelados.entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.entidad IS 'Código de lo que está relacionado con la entidad.';


--
-- Name: COLUMN estudios_tutelados.nombre_plan_estudios; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.nombre_plan_estudios IS 'Nombre del plan de estudios.';


--
-- Name: COLUMN estudios_tutelados.clave_generacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.clave_generacion IS 'Clave de la generación de los alumnos.';


--
-- Name: COLUMN estudios_tutelados.fecha_inicio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.fecha_inicio IS 'Fecha de inicio del estudio tutelar.';


--
-- Name: COLUMN estudios_tutelados.fecha_fin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.fecha_fin IS 'Fecha del fin del estudio tutelar.';


--
-- Name: COLUMN estudios_tutelados.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN estudios_tutelados.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.estudios_tutelados.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: etapa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.etapa (
    id_etapa integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.etapa OWNER TO postgres;

--
-- Name: TABLE etapa; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.etapa IS 'Catálogo de etapa.';


--
-- Name: COLUMN etapa.id_etapa; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.etapa.id_etapa IS 'Identificador único de etapa.';


--
-- Name: COLUMN etapa.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.etapa.nombre IS 'Nombre de la etapa.';


--
-- Name: COLUMN etapa.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.etapa.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN etapa.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.etapa.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN etapa.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.etapa.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.etapa ALTER COLUMN id_etapa ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.etapa_id_etapa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

--
-- Name: filiacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.filiacion (
    id_filiacion integer NOT NULL,
    id_pais character varying(3),
    filiacion character varying(500) NOT NULL,
    organizacion character varying(500),
    ciudad character varying(60),
    created_at date,
    updated_at date
);


ALTER TABLE public.filiacion OWNER TO postgres;

--
-- Name: TABLE filiacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.filiacion IS 'Tabla que resguarda las filiaciones.';


--
-- Name: COLUMN filiacion.id_filiacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.id_filiacion IS 'Identificador único de filiación.';


--
-- Name: COLUMN filiacion.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.id_pais IS 'Identificador único de país. ';


--
-- Name: COLUMN filiacion.filiacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.filiacion IS 'Nombre de la filiación.';


--
-- Name: COLUMN filiacion.organizacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.organizacion IS 'Nombre de la organización. ';


--
-- Name: COLUMN filiacion.ciudad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.ciudad IS 'Nombre de la ciudad asociada a la filiación';


--
-- Name: COLUMN filiacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN filiacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.filiacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: fuente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuente (
    id_fuente character varying(3) NOT NULL,
    nombre character varying(200),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.fuente OWNER TO postgres;

--
-- Name: TABLE fuente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.fuente IS 'Catálogo de fuentes relacionadas con las obras.';


--
-- Name: COLUMN fuente.id_fuente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.fuente.id_fuente IS 'Identificador único de la tabla fuente.';


--
-- Name: COLUMN fuente.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.fuente.nombre IS 'Nombre de la fuente relacionada con las obras.';


--
-- Name: COLUMN fuente.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.fuente.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN fuente.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.fuente.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN fuente.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.fuente.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: fuente_nacional; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuente_nacional (
    id_fuente_nacional character varying(3) NOT NULL,
    nombre character varying(200),
    activo character varying(1),
    created_at timestamp without time zone NOT NULL,
    updated_at date
);


ALTER TABLE public.fuente_nacional OWNER TO postgres;

--
-- Name: grado_academico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.grado_academico (
    id_grado_academico character varying(3) NOT NULL,
    codigo_grado_academico character varying(3),
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.grado_academico OWNER TO postgres;

--
-- Name: TABLE grado_academico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.grado_academico IS 'Catálogo de los grados académicos.';


--
-- Name: COLUMN grado_academico.id_grado_academico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.id_grado_academico IS 'Identificador único del grado académico, representado por números enteros.';


--
-- Name: COLUMN grado_academico.codigo_grado_academico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.codigo_grado_academico IS 'Código único del grado académico.';


--
-- Name: COLUMN grado_academico.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.nombre IS 'Nombre del grado académico.';


--
-- Name: COLUMN grado_academico.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN grado_academico.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN grado_academico.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.grado_academico.updated_at IS 'Fecha y hora de última modificación del registro.';


CREATE TABLE public.gran_area (
    id_gran_area integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);

COMMENT ON TABLE public.gran_area IS 'Catálogo de las diferentes gran áreas.';
COMMENT ON COLUMN public.gran_area.id_gran_area IS 'Identificador único de gran área.';
COMMENT ON COLUMN public.gran_area.nombre IS 'Nombres de los diferentes valores en el catálogo de área.';
COMMENT ON COLUMN public.gran_area.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';
COMMENT ON COLUMN public.gran_area.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.gran_area.updated_at IS 'Fecha y hora de última modificación del registro.';

ALTER TABLE public.gran_area ALTER COLUMN id_gran_area ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.gran_area_id_gran_area_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

ALTER TABLE ONLY public.gran_area
    ADD CONSTRAINT gran_area_pkey PRIMARY KEY (id_gran_area);







--
-- Name: historial_grados_academicos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.historial_grados_academicos (
    id_historial_grados_academicos character varying(10) NOT NULL,
    id_persona integer NOT NULL,
    id_grado_academico character varying(3) NOT NULL,
    fecha_fin date,
    created_at date,
    updated_at date,
    fecha_inicio integer NOT NULL
);


ALTER TABLE public.historial_grados_academicos OWNER TO postgres;

--
-- Name: TABLE historial_grados_academicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.historial_grados_academicos IS 'Tabla que resguarda el historial de los grados académicos relacionados con las personas.';


--
-- Name: COLUMN historial_grados_academicos.id_historial_grados_academicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.id_historial_grados_academicos IS 'identificador unico del historial de los grados academicos';


--
-- Name: COLUMN historial_grados_academicos.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN historial_grados_academicos.id_grado_academico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.id_grado_academico IS 'Identificador único del grado académico, representado por números enteros.';


--
-- Name: COLUMN historial_grados_academicos.fecha_fin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.fecha_fin IS 'Año en el que se obtuvo un grado superior al actual o Nulo.';


--
-- Name: COLUMN historial_grados_academicos.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN historial_grados_academicos.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: COLUMN historial_grados_academicos.fecha_inicio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.historial_grados_academicos.fecha_inicio IS 'Fecha en la que se obtuvo el grado académico.';


--
-- Name: idioma; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.idioma (
    id_idioma character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.idioma OWNER TO postgres;

--
-- Name: TABLE idioma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.idioma IS 'Catálogo de idiomas relacionados con los reportes técnicos.';


--
-- Name: COLUMN idioma.id_idioma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.idioma.id_idioma IS 'Identificador único de idioma.';


--
-- Name: COLUMN idioma.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.idioma.nombre IS 'Nombre de los idiomas del catálogo.';


--
-- Name: COLUMN idioma.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.idioma.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN idioma.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.idioma.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN idioma.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.idioma.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: institucion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.institucion (
    id_institucion character varying(3) NOT NULL,
    id_tipo_institucion character varying(3),
    nombre character varying(200),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.institucion OWNER TO postgres;

--
-- Name: TABLE institucion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.institucion IS 'Catálogo de instituciones.';


--
-- Name: COLUMN institucion.id_institucion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.id_institucion IS 'Identificación única de las instituciones.';


--
-- Name: COLUMN institucion.id_tipo_institucion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.id_tipo_institucion IS 'Identificador único de los tipos de instituciones.';


--
-- Name: COLUMN institucion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.nombre IS 'Nombres de las varias instituciones.';


--
-- Name: COLUMN institucion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN institucion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN institucion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.institucion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: naturaleza; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.naturaleza (
    id_naturaleza character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.naturaleza OWNER TO postgres;

--
-- Name: TABLE naturaleza; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.naturaleza IS 'Catálogo de las naturalezas.';


--
-- Name: COLUMN naturaleza.id_naturaleza; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.naturaleza.id_naturaleza IS 'Identificador único de la naturaleza.';


--
-- Name: COLUMN naturaleza.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.naturaleza.nombre IS 'Nombre de las naturalezas que están relacionadas con las obras.';


--
-- Name: COLUMN naturaleza.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.naturaleza.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN naturaleza.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.naturaleza.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN naturaleza.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.naturaleza.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: nivel_titulacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nivel_titulacion (
    id_nivel_titulacion character varying(3) NOT NULL,
    nombre character varying(200),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.nivel_titulacion OWNER TO postgres;

--
-- Name: TABLE nivel_titulacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.nivel_titulacion IS 'Catálogo que guarda los diferentes niveles de titulación.';


--
-- Name: COLUMN nivel_titulacion.id_nivel_titulacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nivel_titulacion.id_nivel_titulacion IS 'Identificación única de nivel de titulación, representada por 3 caracteres (por ejemplo: **005** para doctorado, **075** para bachillerato, etc.).';


--
-- Name: COLUMN nivel_titulacion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nivel_titulacion.nombre IS 'Nombre del nivel de titulación, representada por 200 caracteres (por ejemplo: **005** para doctorado, **075** para bachillerato, etc.).';


--
-- Name: COLUMN nivel_titulacion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nivel_titulacion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN nivel_titulacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nivel_titulacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN nivel_titulacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nivel_titulacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: nombramiento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nombramiento (
    id_nombramiento integer NOT NULL,
    id_persona integer,
    id_entidad integer,
    id_perfil character varying(3),
    id_situacion_contractual character varying(3),
    id_categoria character varying(3),
    id_categoria_especifica character varying(4),
    id_dedicacion character varying(3),
    hora_semana real,
    fecha_desde date,
    fecha_hasta date,
    codigo_programatico character varying(255),
    peso integer,
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.nombramiento OWNER TO postgres;

--
-- Name: TABLE nombramiento; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.nombramiento IS 'Nombramientos de los académicos';


--
-- Name: COLUMN nombramiento.id_nombramiento; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_nombramiento IS 'Identificador único de nombramientos, representado por números enteros.';


--
-- Name: COLUMN nombramiento.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN nombramiento.id_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_entidad IS 'Identificador único de entidades, representado por números enteros.';


--
-- Name: COLUMN nombramiento.id_perfil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_perfil IS 'Identificador único de perfil, representado con 3 caracteres.';


--
-- Name: COLUMN nombramiento.id_situacion_contractual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_situacion_contractual IS 'Identificador único de la situación académica, representado con 3 caracteres.';


--
-- Name: COLUMN nombramiento.id_categoria; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_categoria IS 'Identificador único de categoría, representado con 3 caracteres.';


--
-- Name: COLUMN nombramiento.id_categoria_especifica; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_categoria_especifica IS 'Identificador único de categorías específicas, representado con 4 caracteres.';


--
-- Name: COLUMN nombramiento.id_dedicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.id_dedicacion IS 'Identificador único de dedicaciones, representado con 3 caracteres.';


--
-- Name: COLUMN nombramiento.hora_semana; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.hora_semana IS 'Horas a la semana relacionadas a algún nombramiento, representado por números enteros.';


--
-- Name: COLUMN nombramiento.fecha_desde; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.fecha_desde IS 'Fecha desde la que se obtuvo el nombramiento.';


--
-- Name: COLUMN nombramiento.fecha_hasta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.fecha_hasta IS 'Fecha hasta donde llega el nombramiento.';


--
-- Name: COLUMN nombramiento.codigo_programatico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.codigo_programatico IS 'Código programático relacionado al nombramiento.';


--
-- Name: COLUMN nombramiento.peso; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.peso IS 'Código que indica el peso del nombramiento, representado con números enteros.';


--
-- Name: COLUMN nombramiento.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN nombramiento.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.nombramiento.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: nombramiento_id_nombramiento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.nombramiento ALTER COLUMN id_nombramiento ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.nombramiento_id_nombramiento_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: obra_tipo_medio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.obra_tipo_medio (
    id_obra_tipo_medio character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.obra_tipo_medio OWNER TO postgres;

--
-- Name: TABLE obra_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.obra_tipo_medio IS 'Catálogo del tipo de medio por el cual se distribuye la obra.';


--
-- Name: COLUMN obra_tipo_medio.id_obra_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.obra_tipo_medio.id_obra_tipo_medio IS 'Identificador único de obra tipo medio.';


--
-- Name: COLUMN obra_tipo_medio.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.obra_tipo_medio.nombre IS 'Nombre del tipo de medio por el cual se distribuye la obra.';


--
-- Name: COLUMN obra_tipo_medio.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.obra_tipo_medio.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN obra_tipo_medio.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.obra_tipo_medio.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN obra_tipo_medio.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.obra_tipo_medio.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: pais; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pais (
    id_pais character varying(3) NOT NULL,
    nombre character varying(100),
    nacionalidad character varying(255),
    iso_3166_a2 character varying(2),
    iso_3166_a3 character varying(3),
    iso_3166_n integer,
    iso_antiguo integer,
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.pais OWNER TO postgres;

--
-- Name: TABLE pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.pais IS 'Catálogo de países.';


--
-- Name: COLUMN pais.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.id_pais IS 'Código del país destino que está relacionado al estímulo, representado con 3 caracteres.(NOTA: Estímulos PASPA).';


--
-- Name: COLUMN pais.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.nombre IS 'Nombre de los países del catálogo (este catálogo es para EstímulosPaspa).';


--
-- Name: COLUMN pais.nacionalidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.nacionalidad IS 'Nombre de la nacionalidad relacionada al país.';


--
-- Name: COLUMN pais.iso_3166_a2; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.iso_3166_a2 IS 'Clave ISO relacionada con el país.';


--
-- Name: COLUMN pais.iso_3166_a3; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.iso_3166_a3 IS 'Clave ISO relacionada con el país.';


--
-- Name: COLUMN pais.iso_3166_n; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.iso_3166_n IS 'Clave ISO relacionada con el país.';


--
-- Name: COLUMN pais.iso_antiguo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.iso_antiguo IS 'Clave ISO antigua relacionada con el país.';


--
-- Name: COLUMN pais.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN pais.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN pais.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pais.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: patente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patente (
    id_patente integer NOT NULL,
    numero_solicitud character varying(20),
    fecha_presentacion date,
    numero_concesion character varying(20),
    fecha_concesion date,
    prioridad character varying(1000),
    titulo character varying(900),
    resumen character varying(3000),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.patente OWNER TO postgres;

--
-- Name: TABLE patente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.patente IS 'Tabla de Patentes Otorgadas';


--
-- Name: COLUMN patente.id_patente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.id_patente IS 'Identificador único de las patentes.';


--
-- Name: COLUMN patente.numero_solicitud; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.numero_solicitud IS 'Número de la solicitud relacionada a las patentes.';


--
-- Name: COLUMN patente.fecha_presentacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.fecha_presentacion IS 'Fecha de la presentación de la patente.';


--
-- Name: COLUMN patente.numero_concesion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.numero_concesion IS 'Número de la concesión relacionada a las patentes.';


--
-- Name: COLUMN patente.fecha_concesion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.fecha_concesion IS 'Fecha en la que se otorgó la concesión de la patente.';


--
-- Name: COLUMN patente.prioridad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.prioridad IS 'Resumen de la prioridad que tiene la patente.';


--
-- Name: COLUMN patente.titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.titulo IS 'Título de la patente.';


--
-- Name: COLUMN patente.resumen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.resumen IS 'Resumen de lo que hace la patente.';


--
-- Name: COLUMN patente.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN patente.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente.updated_at IS 'Fecha y hora de última modificación del registro.
Fecha y hora de creación del registro.';


--
-- Name: patente_entidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patente_entidad (
    id_patente_entidad integer NOT NULL,
    id_patente integer NOT NULL,
    entidad character varying(255),
    created_at date,
    updated_at date
);


ALTER TABLE public.patente_entidad OWNER TO postgres;

--
-- Name: TABLE patente_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.patente_entidad IS 'Entidades Titulares de las patentes otorgadas.';


--
-- Name: COLUMN patente_entidad.id_patente_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente_entidad.id_patente_entidad IS 'Identificador único de patente entidad.';


--
-- Name: COLUMN patente_entidad.id_patente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente_entidad.id_patente IS 'Identificador único de patente.';


--
-- Name: COLUMN patente_entidad.entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente_entidad.entidad IS 'Nombre de la entidad.';


--
-- Name: COLUMN patente_entidad.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente_entidad.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN patente_entidad.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patente_entidad.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: patente_id_patente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.patente ALTER COLUMN id_patente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.patente_id_patente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: patentes_clasificaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patentes_clasificaciones (
    id_patentes_clasificaciones integer NOT NULL,
    id_patente integer NOT NULL,
    id_seccion character varying(1),
    id_clase character varying(3),
    codigo character varying(20),
    created_at date,
    updated_at date
);


ALTER TABLE public.patentes_clasificaciones OWNER TO postgres;

--
-- Name: TABLE patentes_clasificaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.patentes_clasificaciones IS 'Clasificación Internacional de las patentes otorgadas.';


--
-- Name: COLUMN patentes_clasificaciones.id_patentes_clasificaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.id_patentes_clasificaciones IS 'Identificador único de patentes clasificaciones.';


--
-- Name: COLUMN patentes_clasificaciones.id_patente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.id_patente IS 'Identificador único de las patentes.';


--
-- Name: COLUMN patentes_clasificaciones.id_seccion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.id_seccion IS 'Identificador único de sección.';


--
-- Name: COLUMN patentes_clasificaciones.id_clase; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.id_clase IS 'Identificador único de clase.';


--
-- Name: COLUMN patentes_clasificaciones.codigo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.codigo IS 'Código relacionado a las clasificaciones de patentes.';


--
-- Name: COLUMN patentes_clasificaciones.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN patentes_clasificaciones.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_clasificaciones.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: patentes_clasificaciones_id_patentes_clasificaciones_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.patentes_clasificaciones ALTER COLUMN id_patentes_clasificaciones ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.patentes_clasificaciones_id_patentes_clasificaciones_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: patentes_inventores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patentes_inventores (
    id_patentes_inventores integer NOT NULL,
    id_persona integer,
    id_patente integer,
    nombre_externo character varying(255),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.patentes_inventores OWNER TO postgres;

--
-- Name: TABLE patentes_inventores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.patentes_inventores IS 'Relación de Inventores de las patentes otorgadas.';


--
-- Name: COLUMN patentes_inventores.id_patentes_inventores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.id_patentes_inventores IS 'Identificador único de los inventores de las patentes.';


--
-- Name: COLUMN patentes_inventores.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.id_persona IS 'Identificador único de personas.';


--
-- Name: COLUMN patentes_inventores.id_patente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.id_patente IS 'Identificador único de patentes.';


--
-- Name: COLUMN patentes_inventores.nombre_externo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.nombre_externo IS 'Nombre Completo del inventor, en caso de que el mismo no forme parte de la UNAM.';


--
-- Name: COLUMN patentes_inventores.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN patentes_inventores.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.patentes_inventores.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: patentes_inventores_id_patentes_inventores_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.patentes_inventores ALTER COLUMN id_patentes_inventores ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.patentes_inventores_id_patentes_inventores_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: perfil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.perfil (
    id_perfil character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.perfil OWNER TO postgres;

--
-- Name: TABLE perfil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.perfil IS 'Catálogo de perfiles asociados a nombramientos.';


--
-- Name: COLUMN perfil.id_perfil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.perfil.id_perfil IS 'Identificador único de perfil, representado con 3 caracteres.';


--
-- Name: COLUMN perfil.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.perfil.nombre IS 'Nombre del perfil.';


--
-- Name: COLUMN perfil.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.perfil.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN perfil.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.perfil.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN perfil.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.perfil.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: persona; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.persona (
    id_persona integer NOT NULL,
    id_pais character varying(3),
    id_grado_academico character varying(3),
    numero_empleado character varying(25),
    apellido_paterno character varying(255),
    apellido_materno character varying(255),
    nombre character varying(100),
    rfc character varying(25),
    curp character varying(18),
    orcid character varying(25),
    cvu character varying(25),
    researcherid character varying(25),
    scopusid character varying(25),
    fundanetid character varying(25),
    codigo_sexo character varying(1),
    fecha_nacimiento date,
    fecha_alta date,
    antiguedad integer,
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.persona OWNER TO postgres;

--
-- Name: TABLE persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.persona IS 'Tabla que resguarda la información de las personas.';


--
-- Name: COLUMN persona.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN persona.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.id_pais IS 'Código del país, representado con 3 caracteres';


--
-- Name: COLUMN persona.id_grado_academico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.id_grado_academico IS 'Identificador único del grado académico, representado por números enteros.';


--
-- Name: COLUMN persona.numero_empleado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.numero_empleado IS 'Número único del empleado.';


--
-- Name: COLUMN persona.apellido_paterno; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.apellido_paterno IS 'Apellido paterno de la persona.';


--
-- Name: COLUMN persona.apellido_materno; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.apellido_materno IS 'Apellido materno de la persona.';


--
-- Name: COLUMN persona.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.nombre IS 'Nombre o nombres de la persona ';


--
-- Name: COLUMN persona.rfc; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.rfc IS 'RFC asociado a la persona.';


--
-- Name: COLUMN persona.curp; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.curp IS 'El curp asociado a la persona.';


--
-- Name: COLUMN persona.orcid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.orcid IS 'Identificador único ORCID de la persona.';


--
-- Name: COLUMN persona.cvu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.cvu IS 'Clave CVU única de la persona.';


--
-- Name: COLUMN persona.researcherid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.researcherid IS 'Clave única ResearcherID de la persona.';


--
-- Name: COLUMN persona.scopusid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.scopusid IS 'Clave única ScopusId de la persona. ';


--
-- Name: COLUMN persona.fundanetid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.fundanetid IS 'Clave única FundanetId de la persona. FundanetId ';


--
-- Name: COLUMN persona.codigo_sexo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.codigo_sexo IS 'Código de sexo de la persona: puede ser "M" para masculino y "F" para femenino.';

--
-- Name: COLUMN persona.fecha_nacimiento; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.fecha_nacimiento IS 'Fecha de nacimiento de la persona.';


--
-- Name: COLUMN persona.fecha_alta; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.fecha_alta IS 'Fecha en la que se dio de alta a la persona en el sistema.';


--
-- Name: COLUMN persona.antiguedad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.antiguedad IS 'Antigüedad de la persona en el sistema, representada en años como números enteros desde la fecha de alta.';


--
-- Name: COLUMN persona.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN persona.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.persona.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: persona_id_persona_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.persona ALTER COLUMN id_persona ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.persona_id_persona_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: personas_scopus_id; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personas_scopus_id (
    id_personas_scopus_id integer NOT NULL,
    id_persona integer,
    scopusid character varying(25),
    created_at date,
    updated_at date
);


ALTER TABLE public.personas_scopus_id OWNER TO postgres;

--
-- Name: TABLE personas_scopus_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.personas_scopus_id IS 'Identificadores de autor en SCOPUS de los académicos.';


--
-- Name: COLUMN personas_scopus_id.id_personas_scopus_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.personas_scopus_id.id_personas_scopus_id IS 'Identificador único de las personas scopus id, representado por números enteros.';


--
-- Name: COLUMN personas_scopus_id.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.personas_scopus_id.id_persona IS 'Identificador único de las personas, representado por números enteros.';


--
-- Name: COLUMN personas_scopus_id.scopusid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.personas_scopus_id.scopusid IS 'Clave única ScopusId de la persona. ';


--
-- Name: COLUMN personas_scopus_id.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.personas_scopus_id.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN personas_scopus_id.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.personas_scopus_id.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: personas_scopus_id_id_personas_scopus_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.personas_scopus_id ALTER COLUMN id_personas_scopus_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.personas_scopus_id_id_personas_scopus_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: procedencia; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.procedencia (
    id_procedencia character varying(1) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.procedencia OWNER TO postgres;

--
-- Name: TABLE procedencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.procedencia IS 'Catálogo que resguarda los nombres de las diferentes procedencias.';


--
-- Name: COLUMN procedencia.id_procedencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.procedencia.id_procedencia IS 'Identificador único de la procedencia.';


--
-- Name: COLUMN procedencia.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.procedencia.nombre IS 'Nombres de las diferentes procedencias.';


--
-- Name: COLUMN procedencia.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.procedencia.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN procedencia.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.procedencia.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN procedencia.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.procedencia.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: programa_posgrados; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.programa_posgrados (
    id_programa_posgrados integer NOT NULL,
    codigo_programa_posgrados character varying(10),
    nombre character varying(200),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.programa_posgrados OWNER TO postgres;

--
-- Name: TABLE programa_posgrados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.programa_posgrados IS 'Catálogo que guarda los programas de los posgrados para estudios tutelados y docencia impartida.';


--
-- Name: COLUMN programa_posgrados.id_programa_posgrados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.id_programa_posgrados IS 'Identificador único del programa de posgrados relacionado con los estudios tutelados y docencia impartida.';


--
-- Name: COLUMN programa_posgrados.codigo_programa_posgrados; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.codigo_programa_posgrados IS 'codigo relacionado al nombre del programa ';


--
-- Name: COLUMN programa_posgrados.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.nombre IS 'Nombre de los programas de posgrado para estudios tutelados y docencia impartida.';


--
-- Name: COLUMN programa_posgrados.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN programa_posgrados.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN programa_posgrados.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.programa_posgrados.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: programa_posgrados_id_programa_posgrados_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.programa_posgrados ALTER COLUMN id_programa_posgrados ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.programa_posgrados_id_programa_posgrados_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: proyecto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proyecto (
    id_proyecto integer NOT NULL,
    id_proyecto_en_origen character varying(30), --ok
    id_area integer, --ok
    id_tipo_proyecto integer, --ok
    id_convocatoria_proyectos integer, --ok
    id_procedencia character varying(1), --ok
    id_disciplina integer, --ok
    id_especialidad integer, --ok
    id_etapa integer, --ok
    id_situacion character varying(1), --ok
    nombre character varying(1500),
    codigo character varying(30),
    fecha_inicio date,
    fecha_fin date,
    observaciones character varying(500),
    fecha_situacion date,
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.proyecto OWNER TO postgres;

--
-- Name: TABLE proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.proyecto IS 'Tabla que resguarda la información de los Proyectos';


--
-- Name: COLUMN proyecto.id_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_proyecto IS 'Identificador único de proyectos.';


--
-- Name: COLUMN proyecto.id_area; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_area IS 'Identificador único del área.';


--
-- Name: COLUMN proyecto.id_tipo_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_tipo_proyecto IS 'Identificador único de los tipos de proyectos.';


--
-- Name: COLUMN proyecto.id_convocatoria_proyectos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_convocatoria_proyectos IS 'Identificador único de la convocatoria proyectos.';


--
-- Name: COLUMN proyecto.id_procedencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_procedencia IS 'Identificador único de la procedencia.';


--
-- Name: COLUMN proyecto.id_disciplina; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_disciplina IS 'Identificador único de la disciplina.';


--
-- Name: COLUMN proyecto.id_especialidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_especialidad IS 'Identificador único de la especialidad.';


--
-- Name: COLUMN proyecto.id_etapa; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_etapa IS 'Identificador único de etapa.';


--
-- Name: COLUMN proyecto.id_situacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.id_situacion IS 'Identificador único de la situación del proyecto.';


--
-- Name: COLUMN proyecto.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.nombre IS 'Nombre del proyecto.';


--
-- Name: COLUMN proyecto.codigo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.codigo IS 'Código del proyecto.';


--
-- Name: COLUMN proyecto.fecha_inicio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.fecha_inicio IS 'Fecha de inicio del proyecto.';


--
-- Name: COLUMN proyecto.fecha_fin; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.fecha_fin IS 'Fecha de fin del proyecto.';


--
-- Name: COLUMN proyecto.observaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.observaciones IS 'Observaciones del proyecto.';


--
-- Name: COLUMN proyecto.fecha_situacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.fecha_situacion IS 'Fecha en la que se dio la situación.';


--
-- Name: COLUMN proyecto.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.created_at IS 'Fecha en la que se dio la situación del proyecto.';


--
-- Name: COLUMN proyecto.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: proyecto_id_proyecto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.proyecto ALTER COLUMN id_proyecto ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.proyecto_id_proyecto_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: proyecto_persona; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proyecto_persona (
    id_proyecto_persona integer NOT NULL,
    id_proyecto integer,
    id_persona integer,
    id_tipo_participacion_proyecto character varying(2),
    externo character varying(255),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.proyecto_persona OWNER TO postgres;

--
-- Name: TABLE proyecto_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.proyecto_persona IS 'Relación de personas que participan en los proyectos.';


--
-- Name: COLUMN proyecto_persona.id_proyecto_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.id_proyecto_persona IS 'Identificador único de proyecto personas.';


--
-- Name: COLUMN proyecto_persona.id_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.id_proyecto IS 'Identificador único de proyecto.';


--
-- Name: COLUMN proyecto_persona.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.id_persona IS 'Identificador único de personas.';


--
-- Name: COLUMN proyecto_persona.id_tipo_participacion_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.id_tipo_participacion_proyecto IS 'Catálogo de los tipos de participaciones de los proyectos.';


--
-- Name: COLUMN proyecto_persona.externo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.externo IS 'Nombre Completo del participante, en caso de que el mismo no forme parte de la UNAM.';


--
-- Name: COLUMN proyecto_persona.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN proyecto_persona.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.proyecto_persona.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: proyecto_persona_id_proyecto_persona_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.proyecto_persona ALTER COLUMN id_proyecto_persona ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.proyecto_persona_id_proyecto_persona_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: public_obras_filiaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.public_obras_filiaciones (
    id_public_obras_filiaciones integer NOT NULL,
    id_publicacion integer,
    ref_filiacion_cat integer,
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.public_obras_filiaciones OWNER TO postgres;

--
-- Name: TABLE public_obras_filiaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.public_obras_filiaciones IS 'Relación de filiaciones de las publicaciones cuyo medio de publicación es una obra con ISBN';


--
-- Name: COLUMN public_obras_filiaciones.id_public_obras_filiaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.public_obras_filiaciones.id_public_obras_filiaciones IS 'Identificador único de publicaciones obras filiaciones.';


--
-- Name: COLUMN public_obras_filiaciones.id_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.public_obras_filiaciones.id_publicacion IS 'Identificador único de publicaciones obras y revistas.';


--
-- Name: COLUMN public_obras_filiaciones.ref_filiacion_cat; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.public_obras_filiaciones.ref_filiacion_cat IS 'UNAM_FUNDANET.nvpb_filiaciones.identificador';


--
-- Name: COLUMN public_obras_filiaciones.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.public_obras_filiaciones.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN public_obras_filiaciones.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.public_obras_filiaciones.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: public_obras_filiaciones_id_public_obras_filiaciones_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.public_obras_filiaciones ALTER COLUMN id_public_obras_filiaciones ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.public_obras_filiaciones_id_public_obras_filiaciones_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: publicacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publicacion (
    id_publicacion integer NOT NULL,
    id_obra_tipo_medio character varying(3),
    id_ambito character varying(3),
    id_idioma character varying(3),
    id_naturaleza character varying(3),
    id_pais character varying(3),
    id_alcance character varying(3),
    id_tipo_colaboracion_obra character varying(1),
    id_estado character varying(1),
    id_revista_tipo_medio character varying(3),
    id_tipo_colaboracion_revista character varying(1),
    ref_obra integer,
    obra_isbn character varying(100),
    obra_codigo_propio character varying(20),
    revista_codigo_propio character varying(20),
    revista_titulo character varying(255),
    obra_titulo character varying(255),
    obra_coleccion character varying(255),
    obra_numero_edicion character varying(20),
    lugar_edicion character varying(255),
    editorial character varying(255),
    editorial_propia character varying(1),
    arbitrada character varying(1),
    direccion_electronica character varying(255),
    titulo character varying(900),
    fecha_publicacion date,
    pagina_inicial integer,
    pagina_final integer,
    ejemplar_volumen character varying(25),
    sub_volumen character varying(50),
    doi character varying(500),
    codigo_propio character varying(20),
    acceso_electronico character varying(255),
    abstract character varying(6000),
    numero_citas integer,
    palabras_clave character varying(1000),
    observaciones character varying(255),
    citas_recibidas integer,
    wosid character varying(20),
    pubmedid character varying(20),
    medio_ambiente character varying(1),
    scopusid character varying(20),
    fecha_envio date,
    fecha_aceptacion date,
    fecha_ahead_of_print date,
    revistaissn character varying(13),
    revista_titulo_abreviado character varying(253),
    factor_impacto_jcr integer,
    cuartil_jcr integer,
    decil_jcr integer,
    categoria_jcr character varying(100),
    factor_impacto_sjr integer,
    cuartil_sjr integer,
    decil_sjr integer,
    categoria_sjr character varying(100),
    tipo character varying(1),
    created_at date NOT NULL,
    updated_at date,
    id_fuente_nacional character varying(3) NOT NULL
);


ALTER TABLE public.publicacion OWNER TO postgres;

--
-- Name: TABLE publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.publicacion IS 'Tabla de publicaciones cuyo medio de publicación es una obra con ISBN y  publicaciones cuyo medio de publicación es una obra seriada (con ISSN)';


--
-- Name: COLUMN publicacion.id_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_publicacion IS 'Identificador único de publicaciones obras y revistas.';


--
-- Name: COLUMN publicacion.id_obra_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_obra_tipo_medio IS 'Identificador único de tipo medio.';


--
-- Name: COLUMN publicacion.id_ambito; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_ambito IS 'Identificador único del ámbito, utilizado por las obras y las revistas.';


--
-- Name: COLUMN publicacion.id_idioma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_idioma IS 'Identificador único del idioma de la obra o de la revista.';


--
-- Name: COLUMN publicacion.id_naturaleza; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_naturaleza IS 'Identificador único de la naturaleza utilizado para las obras y las revistas.';


--
-- Name: COLUMN publicacion.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_pais IS 'Identificador único de obra del país, utilizado en obras y revistas.';


--
-- Name: COLUMN publicacion.id_alcance; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_alcance IS 'Identificador único de alcance, este se utiliza con las obras y revistas.';


--
-- Name: COLUMN publicacion.id_tipo_colaboracion_obra; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_tipo_colaboracion_obra IS 'Identificador único del tipo de colaboración usado para las obras/revistas.';


--
-- Name: COLUMN publicacion.id_estado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_estado IS 'Identificador único de estado, este se utiliza para los datos relacionados con revistas.';


--
-- Name: COLUMN publicacion.id_revista_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_revista_tipo_medio IS 'Identificador único de revista tipo medio.';


--
-- Name: COLUMN publicacion.id_tipo_colaboracion_revista; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.id_tipo_colaboracion_revista IS 'Identificador único del tipo de colaboración usado para las revistas.';


--
-- Name: COLUMN publicacion.ref_obra; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.ref_obra IS 'Referencia a la obra a la que pertenece la publicación';


--
-- Name: COLUMN publicacion.obra_isbn; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.obra_isbn IS 'Clave ISBN de los libros.';


--
-- Name: COLUMN publicacion.obra_codigo_propio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.obra_codigo_propio IS 'Código propio de la obra.';


--
-- Name: COLUMN publicacion.revista_codigo_propio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.revista_codigo_propio IS 'Código propio de la revista.';


--
-- Name: COLUMN publicacion.revista_titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.revista_titulo IS 'Títulos de las revistas.';


--
-- Name: COLUMN publicacion.obra_titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.obra_titulo IS 'Títulos de las obras.';


--
-- Name: COLUMN publicacion.obra_coleccion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.obra_coleccion IS 'Nombre de la colección a la que pertenece la obra (si es que tiene alguna colección).';


--
-- Name: COLUMN publicacion.obra_numero_edicion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.obra_numero_edicion IS 'El número de edición de las obras.';


--
-- Name: COLUMN publicacion.lugar_edicion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.lugar_edicion IS 'Lugar donde se editó la obra/revista.';


--
-- Name: COLUMN publicacion.editorial; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.editorial IS 'Nombre de la editorial a la que pertenece la obra/revista.';


--
-- Name: COLUMN publicacion.editorial_propia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.editorial_propia IS 'Evalúa si la obra/revista tiene editorial propia.';


--
-- Name: COLUMN publicacion.arbitrada; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.arbitrada IS 'Evalúa si la obra/revista está arbitrada.';


--
-- Name: COLUMN publicacion.direccion_electronica; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.direccion_electronica IS 'La dirección electrónica de la obra/revista.';


--
-- Name: COLUMN publicacion.titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.titulo IS 'Título de la obra/revista.';


--
-- Name: COLUMN publicacion.fecha_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.fecha_publicacion IS 'Fecha de publicación de la obra/revista.';


--
-- Name: COLUMN publicacion.pagina_inicial; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.pagina_inicial IS 'Número de la página inicial de la obra/revista.';


--
-- Name: COLUMN publicacion.pagina_final; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.pagina_final IS 'Número de la página final de la obra/revista.';


--
-- Name: COLUMN publicacion.ejemplar_volumen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.ejemplar_volumen IS 'Volumen del ejemplar de la obra/revista.';


--
-- Name: COLUMN publicacion.sub_volumen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.sub_volumen IS 'Nombre del subvolumen de la obra o revista';


--
-- Name: COLUMN publicacion.doi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.doi IS 'Identificador único y permanente para las publicaciones electrónicas ya sean de obras o revistas.';


--
-- Name: COLUMN publicacion.codigo_propio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.codigo_propio IS 'Código propio de la obra/revista.';


--
-- Name: COLUMN publicacion.acceso_electronico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.acceso_electronico IS 'Acceso electrónico a la obra/revista.';


--
-- Name: COLUMN publicacion.abstract; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.abstract IS 'Dato usado en obras y revistas.';


--
-- Name: COLUMN publicacion.numero_citas; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.numero_citas IS 'Número de citas relacionadas con la obra/revista.';


--
-- Name: COLUMN publicacion.palabras_clave; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.palabras_clave IS 'Palabras clave que tienen relación con la obra/revistas.';


--
-- Name: COLUMN publicacion.observaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.observaciones IS 'Observaciones que se le hacen a la obra/revistas.';


--
-- Name: COLUMN publicacion.citas_recibidas; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.citas_recibidas IS 'Citas recibidas con las que se relaciona la obra/revistas.';


--
-- Name: COLUMN publicacion.wosid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.wosid IS 'El WOSID relacionado a la obra/revistas.';


--
-- Name: COLUMN publicacion.pubmedid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.pubmedid IS 'El PubMedID relacionado con las obras/revistas.';


--
-- Name: COLUMN publicacion.medio_ambiente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.medio_ambiente IS 'Dato de medio ambiente relacionado con las obras y revistas.';


--
-- Name: COLUMN publicacion.scopusid; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.scopusid IS 'El ScopusID relacionado a la obra/revistas';


--
-- Name: COLUMN publicacion.fecha_envio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.fecha_envio IS 'Fecha en la que se envió la revista.';


--
-- Name: COLUMN publicacion.fecha_aceptacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.fecha_aceptacion IS 'Fecha de la aceptación de la revista.';


--
-- Name: COLUMN publicacion.fecha_ahead_of_print; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.fecha_ahead_of_print IS 'Fecha en la que se imprimió la revista.';


--
-- Name: COLUMN publicacion.revistaissn; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.revistaissn IS 'Código único ISSN de las revistas.';


--
-- Name: COLUMN publicacion.revista_titulo_abreviado; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.revista_titulo_abreviado IS 'Título abreviado de la revista.';


--
-- Name: COLUMN publicacion.factor_impacto_jcr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.factor_impacto_jcr IS 'Factor de impacto Jcr (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.cuartil_jcr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.cuartil_jcr IS 'Cuartil jcr (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.decil_jcr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.decil_jcr IS 'Decil jcr (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.categoria_jcr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.categoria_jcr IS 'Categoría CJR (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.factor_impacto_sjr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.factor_impacto_sjr IS 'Factor de impacto sir (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.cuartil_sjr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.cuartil_sjr IS 'Cuartil sjr (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.decil_sjr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.decil_sjr IS 'Decil sjr (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.categoria_sjr; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.categoria_sjr IS 'Categoría SJR (Dato relacionado con la revista).';


--
-- Name: COLUMN publicacion.tipo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.tipo IS 'Dato que indica si el registro está relacionado con una revista o una obra. Si es una obra, estará representado por "L"; para revista, será una "R".';


--
-- Name: COLUMN publicacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN publicacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: publicacion_id_publicacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.publicacion ALTER COLUMN id_publicacion ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.publicacion_id_publicacion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: publicaciones_autores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publicaciones_autores (
    id_publicaciones_autores integer NOT NULL,
    id_persona integer,
    id_publicacion integer,
    id_calidad_de_publicaciones_autores character varying(3),
    tipo_autor character varying(1),
    firma character varying(80),
    autor_correspondencia character varying(1),
    posicion integer,
    nombre_externo character varying(255),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.publicaciones_autores OWNER TO postgres;

--
-- Name: TABLE publicaciones_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.publicaciones_autores IS 'Relación de Participantes en las publicaciones cuyo medio de publicación es una obra con ISBN';


--
-- Name: COLUMN publicaciones_autores.id_publicaciones_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.id_publicaciones_autores IS 'Identificador único de publicaciones autores.';


--
-- Name: COLUMN publicaciones_autores.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.id_persona IS 'identificador unico de las personas.';


--
-- Name: COLUMN publicaciones_autores.id_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.id_publicacion IS 'Identificador único de publicaciones obras y revistas.';


--
-- Name: COLUMN publicaciones_autores.id_calidad_de_publicaciones_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.id_calidad_de_publicaciones_autores IS 'Identificador único de la tabla calidad de publicaciones_autores.';


--
-- Name: COLUMN publicaciones_autores.tipo_autor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.tipo_autor IS 'Carácter para ver el tipo de autor (Interno o Externo).';


--
-- Name: COLUMN publicaciones_autores.firma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.firma IS 'Firmas relacionadas a los participantes de las publicaciones.';


--
-- Name: COLUMN publicaciones_autores.autor_correspondencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.autor_correspondencia IS 'Evalúa el campo con Sí o No.';


--
-- Name: COLUMN publicaciones_autores.posicion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.posicion IS 'Almacena la Posición del autor en la obra ISBN.';


--
-- Name: COLUMN publicaciones_autores.nombre_externo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.nombre_externo IS 'Nombre Completo del participante, en caso de que el mismo no forme parte de la UNAM.';


--
-- Name: COLUMN publicaciones_autores.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN publicaciones_autores.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_autores.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: publicaciones_autores_id_publicaciones_autores_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.publicaciones_autores ALTER COLUMN id_publicaciones_autores ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.publicaciones_autores_id_publicaciones_autores_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: publicaciones_fuentes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publicaciones_fuentes (
    id_publicaciones_fuentes integer NOT NULL,
    id_publicacion integer,
    id_fuente character varying(3),
    localizador character varying(20),
    citas_recibidas integer,
    cuartil integer,
    decil integer,
    categoria character varying(100),
    factor_impacto numeric(6,3),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.publicaciones_fuentes OWNER TO postgres;

--
-- Name: TABLE publicaciones_fuentes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.publicaciones_fuentes IS 'Relación de fuentes en donde se pueden encontrar las publicaciones.';


--
-- Name: COLUMN publicaciones_fuentes.id_publicaciones_fuentes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.id_publicaciones_fuentes IS 'Identificador único de publicaciones fuentes.';


--
-- Name: COLUMN publicaciones_fuentes.id_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.id_publicacion IS 'Identificador único de publicaciones obras y revistas.';


--
-- Name: COLUMN publicaciones_fuentes.id_fuente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.id_fuente IS 'Identificador único de fuente.';


--
-- Name: COLUMN publicaciones_fuentes.localizador; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.localizador IS 'Clave localizadora de algunas publicaciones.';


--
-- Name: COLUMN publicaciones_fuentes.citas_recibidas; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.citas_recibidas IS 'Número de citas recibidas relacionadas a una obra.';


--
-- Name: COLUMN publicaciones_fuentes.cuartil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.cuartil IS 'Se usa para describir en qué parte del cuartil está.';


--
-- Name: COLUMN publicaciones_fuentes.decil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.decil IS 'Se usa para describir en qué parte del decil está.';


--
-- Name: COLUMN publicaciones_fuentes.categoria; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.categoria IS 'Categoría relacionada a la obra.';


--
-- Name: COLUMN publicaciones_fuentes.factor_impacto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.factor_impacto IS 'Número del factor de impacto.';


--
-- Name: COLUMN publicaciones_fuentes.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN publicaciones_fuentes.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.publicaciones_fuentes.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: publicaciones_fuentes_id_publicaciones_fuentes_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.publicaciones_fuentes ALTER COLUMN id_publicaciones_fuentes ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.publicaciones_fuentes_id_publicaciones_fuentes_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: reportes_autores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reportes_autores (
    id_reportes_autores integer NOT NULL,
    id_reportes_tecnicos integer,
    id_persona integer,
    id_calidad_de_reportes_autores character varying(3),
    autor_correspondencia character varying(1),
    tipo_autor character varying(1),
    firma character varying(80),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.reportes_autores OWNER TO postgres;

--
-- Name: TABLE reportes_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.reportes_autores IS 'Relación de Participantes en los reportes técnicos';


--
-- Name: COLUMN reportes_autores.id_reportes_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.id_reportes_autores IS 'Identificador único de los reportes autores.';


--
-- Name: COLUMN reportes_autores.id_reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.id_reportes_tecnicos IS 'Identificador único de los reportes técnicos.';


--
-- Name: COLUMN reportes_autores.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.id_persona IS 'Identificador único de personas.';


--
-- Name: COLUMN reportes_autores.id_calidad_de_reportes_autores; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.id_calidad_de_reportes_autores IS 'Identificador único de la tabla calidad de reportes_autores.';


--
-- Name: COLUMN reportes_autores.autor_correspondencia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.autor_correspondencia IS 'Evalúa el campo con Sí o No.';


--
-- Name: COLUMN reportes_autores.tipo_autor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.tipo_autor IS 'Tipo de autor, evalúa si es interno o externo.';


--
-- Name: COLUMN reportes_autores.firma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.firma IS 'Firma relacionada a los reportes autores.';


--
-- Name: COLUMN reportes_autores.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN reportes_autores.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_autores.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: reportes_tecnicos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reportes_tecnicos (
    id_reportes_tecnicos integer NOT NULL,
    id_entidad_solicita character varying(18),
    id_idioma character varying(3),
    id_ambito character varying(3),
    id_naturaleza character varying(3),
    id_alcance_reportes_tecnicos character varying(3),
    titulo character varying(900),
    fecha_publicacion date,
    pagina_inicial integer,
    pagina_final integer,
    doi character varying(100),
    codigo_propio character varying(20),
    acceso_electronico character varying(255),
    abstract character varying(6000),
    palabras_clave character varying(1000),
    observaciones character varying(255),
    medio_ambiente character(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.reportes_tecnicos OWNER TO postgres;

--
-- Name: TABLE reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.reportes_tecnicos IS 'Tabla de reportes técnicos o cualquier otro tipo de producto que no forme parte de una obra con ISBN o de una obra seriada (con ISSN).';


--
-- Name: COLUMN reportes_tecnicos.id_reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_reportes_tecnicos IS 'Identificador único de los reportes técnicos.';


--
-- Name: COLUMN reportes_tecnicos.id_entidad_solicita; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_entidad_solicita IS 'Identificador único de las entidades solicitadas.';


--
-- Name: COLUMN reportes_tecnicos.id_idioma; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_idioma IS 'Identificador único del idioma.';


--
-- Name: COLUMN reportes_tecnicos.id_ambito; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_ambito IS 'Identificador único de los diferentes ámbitos.';


--
-- Name: COLUMN reportes_tecnicos.id_naturaleza; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_naturaleza IS 'Identificador único de naturaleza.';


--
-- Name: COLUMN reportes_tecnicos.id_alcance_reportes_tecnicos; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.id_alcance_reportes_tecnicos IS 'Identificador único de la tabla alcance_reportes_tecnicos.';


--
-- Name: COLUMN reportes_tecnicos.titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.titulo IS 'Título del reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.fecha_publicacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.fecha_publicacion IS 'Fecha de publicación del reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.pagina_inicial; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.pagina_inicial IS 'Número de la página inicial del reporte técnico, representada con un número entero.';


--
-- Name: COLUMN reportes_tecnicos.pagina_final; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.pagina_final IS 'Número de la página final del reporte técnico, representada con un número entero.';


--
-- Name: COLUMN reportes_tecnicos.doi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.doi IS 'Código DOI relacionado al reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.codigo_propio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.codigo_propio IS 'Código propio relacionado a el reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.acceso_electronico; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.acceso_electronico IS 'Acceso electrónico relacionado al reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.abstract; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.abstract IS 'Código de abstract relacionado al reporte técnico.';


--
-- Name: COLUMN reportes_tecnicos.palabras_clave; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.palabras_clave IS 'Palabras clave relacionadas a los reportes técnicos.';


--
-- Name: COLUMN reportes_tecnicos.observaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.observaciones IS 'Observaciones relacionadas a los reportes técnicos.';


--
-- Name: COLUMN reportes_tecnicos.medio_ambiente; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.medio_ambiente IS 'Medio ambiente relacionado a los reportes técnicos, se evaluó con S o N.';


--
-- Name: COLUMN reportes_tecnicos.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN reportes_tecnicos.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.reportes_tecnicos.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: reportes_tecnicos_id_reportes_tecnicos_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.reportes_tecnicos ALTER COLUMN id_reportes_tecnicos ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reportes_tecnicos_id_reportes_tecnicos_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: revista_tipo_medio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.revista_tipo_medio (
    id_revista_tipo_medio character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.revista_tipo_medio OWNER TO postgres;

--
-- Name: TABLE revista_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.revista_tipo_medio IS 'Catálogo del tipo de medio por el cual se distribuye la revista.';


--
-- Name: COLUMN revista_tipo_medio.id_revista_tipo_medio; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.revista_tipo_medio.id_revista_tipo_medio IS 'Identificador único de revista tipo medio.';


--
-- Name: COLUMN revista_tipo_medio.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.revista_tipo_medio.nombre IS 'Nombre del tipo de medio por el cual se distribuye la obra.';


--
-- Name: COLUMN revista_tipo_medio.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.revista_tipo_medio.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN revista_tipo_medio.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.revista_tipo_medio.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN revista_tipo_medio.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.revista_tipo_medio.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: seccion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seccion (
    id_seccion character varying(1) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.seccion OWNER TO postgres;

--
-- Name: TABLE seccion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.seccion IS 'Catálogo de las secciones.';


--
-- Name: COLUMN seccion.id_seccion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.seccion.id_seccion IS 'Identificador único de sección.';


--
-- Name: COLUMN seccion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.seccion.nombre IS 'Nombre de las diferentes secciones.';


--
-- Name: COLUMN seccion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.seccion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN seccion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.seccion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN seccion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.seccion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: situacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.situacion (
    id_situacion character varying(1) NOT NULL,
    nombre character varying(20),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.situacion OWNER TO postgres;

--
-- Name: TABLE situacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.situacion IS 'Catálogo que contiene los datos de las situaciones del proyecto.';


--
-- Name: COLUMN situacion.id_situacion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion.id_situacion IS 'Identificador único de la situación del proyecto.';


--
-- Name: COLUMN situacion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion.nombre IS 'Nombre de los tipos de situaciones que puede tener el proyecto.';


--
-- Name: COLUMN situacion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN situacion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN situacion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: situacion_contractual; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.situacion_contractual (
    id_situacion_contractual character varying(3) NOT NULL,
    nombre character varying(100),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.situacion_contractual OWNER TO postgres;

--
-- Name: TABLE situacion_contractual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.situacion_contractual IS 'Catálogo de las situaciones contractuales.';


--
-- Name: COLUMN situacion_contractual.id_situacion_contractual; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion_contractual.id_situacion_contractual IS 'Identificador único de la situación contractual, representado con 2 caracteres.';


--
-- Name: COLUMN situacion_contractual.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion_contractual.nombre IS 'Nombre de la situación académica.';


--
-- Name: COLUMN situacion_contractual.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion_contractual.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN situacion_contractual.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion_contractual.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN situacion_contractual.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.situacion_contractual.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tarea_carga; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarea_carga (
    id_tarea_carga integer NOT NULL,
    nombre character varying NOT NULL,
    id_estado_carga integer
);


ALTER TABLE public.tarea_carga OWNER TO postgres;

--
-- Name: TABLE tarea_carga; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tarea_carga IS 'Tabla para guardar el registro de los trabajos de carga de datos';


--
-- Name: tarea_carga_id_tarea_carga_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tarea_carga ALTER COLUMN id_tarea_carga ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tarea_carga_id_tarea_carga_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tesis1; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tesis1 (
    id_tesis1 integer NOT NULL,
    id_tipo_tesis character varying(3),
    id_pais character varying(3),
    id_entidad integer,
    id_tesis_en_origen character varying(20),
    fecha_examen date,
    ciudad_lectura character varying(100),
    observaciones character varying(255),
    url character varying(255),
    codigo character varying(10),
    titulo character varying(900),
    created_at date NOT NULL,
    updated_at date,
    tema character varying(255)
);


ALTER TABLE public.tesis1 OWNER TO postgres;

--
-- Name: TABLE tesis1; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tesis1 IS 'Tabla sobre las tesis en las que han participado los académicos de la UNAM';


--
-- Name: COLUMN tesis1.id_tesis1; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.id_tesis1 IS 'Identificador único de tesis.';


--
-- Name: COLUMN tesis1.id_tipo_tesis; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.id_tipo_tesis IS 'Identificador único del tipo de tesis.';


--
-- Name: COLUMN tesis1.id_pais; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.id_pais IS 'Identificador único de país.';


--
-- Name: COLUMN tesis1.id_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.id_entidad IS 'Identificador único de las instituciones.';


--
-- Name: COLUMN tesis1.id_tesis_en_origen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.id_tesis_en_origen IS 'Se utiliza para para saber su identificador en el sistema de procedencia.';


--
-- Name: COLUMN tesis1.fecha_examen; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.fecha_examen IS 'Fecha en la que se realizará el examen.';


--
-- Name: COLUMN tesis1.ciudad_lectura; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.ciudad_lectura IS 'Ciudad donde se realizó la lectura de la tesis.';


--
-- Name: COLUMN tesis1.observaciones; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.observaciones IS 'Observaciones referentes a la tesis.';


--
-- Name: COLUMN tesis1.url; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.url IS 'Dirección electrónica relacionada a la tesis.';


--
-- Name: COLUMN tesis1.codigo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.codigo IS 'Código de la tesis, en caso de que se requiera.';


--
-- Name: COLUMN tesis1.titulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.titulo IS 'Nombre del título.';


--
-- Name: COLUMN tesis1.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tesis1.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis1.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tesis1_id_tesis1_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tesis1 ALTER COLUMN id_tesis1 ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tesis1_id_tesis1_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tesis_participantes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tesis_participantes (
    id_tesis_participantes integer NOT NULL,
    id_persona integer,
    id_tesis1 integer,
    id_calidad_de_tesis_participantes character varying(3),
    tipo_participante character varying(1),
    posicion integer,
    nombre_externo character varying(255),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tesis_participantes OWNER TO postgres;

--
-- Name: TABLE tesis_participantes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tesis_participantes IS 'Relación de Participantes en las tesis.';


--
-- Name: COLUMN tesis_participantes.id_tesis_participantes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.id_tesis_participantes IS 'Identificador único de tesis participantes.';


--
-- Name: COLUMN tesis_participantes.id_persona; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.id_persona IS 'Identificador único de persona.';


--
-- Name: COLUMN tesis_participantes.id_tesis1; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.id_tesis1 IS 'Identificador único de las tesis.';


--
-- Name: COLUMN tesis_participantes.id_calidad_de_tesis_participantes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.id_calidad_de_tesis_participantes IS 'Identificador único de calidad de tesis_participantes.';


--
-- Name: COLUMN tesis_participantes.tipo_participante; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.tipo_participante IS 'Evalúa el tipo de participante.';


--
-- Name: COLUMN tesis_participantes.posicion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.posicion IS 'La posisión se obtiene a partir del orden de participante en la hoga de carga Participantes Dentro de el mismo código de tesis (Columna codigo de la hoja de carga).';


--
-- Name: COLUMN tesis_participantes.nombre_externo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.nombre_externo IS 'Nombre Completo del participante, en caso de que el mismo no forme parte de la UNAM.';


--
-- Name: COLUMN tesis_participantes.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tesis_participantes.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tesis_participantes.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tesis_participantes_id_tesis_participantes_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tesis_participantes ALTER COLUMN id_tesis_participantes ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tesis_participantes_id_tesis_participantes_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tipo_colaboracion_obra; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_colaboracion_obra (
    id_tipo_colaboracion_obra character varying(1) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_colaboracion_obra OWNER TO postgres;

--
-- Name: TABLE tipo_colaboracion_obra; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_colaboracion_obra IS 'Catálogo de los tipos de colaboraciones de las obras.';


--
-- Name: COLUMN tipo_colaboracion_obra.id_tipo_colaboracion_obra; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_obra.id_tipo_colaboracion_obra IS 'Identificador único de la tabla tipo colaboraciones de las obras.';


--
-- Name: COLUMN tipo_colaboracion_obra.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_obra.nombre IS 'Nombre de los tipos de colaboraciones e las obras.';


--
-- Name: COLUMN tipo_colaboracion_obra.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_obra.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_colaboracion_obra.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_obra.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_colaboracion_obra.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_obra.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_colaboracion_revista; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_colaboracion_revista (
    id_tipo_colaboracion_revista character varying(1) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_colaboracion_revista OWNER TO postgres;

--
-- Name: TABLE tipo_colaboracion_revista; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_colaboracion_revista IS 'Catálogo de los tipos de colaboraciones de las revista.';


--
-- Name: COLUMN tipo_colaboracion_revista.id_tipo_colaboracion_revista; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_revista.id_tipo_colaboracion_revista IS 'Identificador único de la tabla tipo colaboraciones de las revista.';


--
-- Name: COLUMN tipo_colaboracion_revista.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_revista.nombre IS 'Nombre de los tipos de colaboraciones de las revista.';


--
-- Name: COLUMN tipo_colaboracion_revista.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_revista.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_colaboracion_revista.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_revista.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_colaboracion_revista.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_colaboracion_revista.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_entidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_entidad (
    id_tipo_entidad character varying(1) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date,
    updated_at date
);


ALTER TABLE public.tipo_entidad OWNER TO postgres;

--
-- Name: TABLE tipo_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_entidad IS 'catalogo de los tipos de entidades';


--
-- Name: COLUMN tipo_entidad.id_tipo_entidad; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_entidad.id_tipo_entidad IS 'Identificador único del tipo de entidad, representado por 1 carácter (por ejemplo: **C** para centro o **E** para escuela).';


--
-- Name: COLUMN tipo_entidad.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_entidad.nombre IS 'Nombre del tipo de la entidad.';


--
-- Name: COLUMN tipo_entidad.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_entidad.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_entidad.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_entidad.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_entidad.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_entidad.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_estimulo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_estimulo (
    id_tipo_estimulo integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_estimulo OWNER TO postgres;

--
-- Name: TABLE tipo_estimulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_estimulo IS 'Catálogo que contiene los diferentes tipos de estímulos.';


--
-- Name: COLUMN tipo_estimulo.id_tipo_estimulo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_estimulo.id_tipo_estimulo IS 'Identificador único del tipo de estímulo., representado por números enteros.';


--
-- Name: COLUMN tipo_estimulo.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_estimulo.nombre IS 'Nombre del tipo de estímulo que recibe el académico.';


--
-- Name: COLUMN tipo_estimulo.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_estimulo.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_estimulo.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_estimulo.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_estimulo.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_estimulo.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_estimulo_id_tipo_estimulo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tipo_estimulo ALTER COLUMN id_tipo_estimulo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tipo_estimulo_id_tipo_estimulo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tipo_institucion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_institucion (
    id_tipo_institucion character varying(3) NOT NULL,
    nombre character varying(200),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_institucion OWNER TO postgres;

--
-- Name: TABLE tipo_institucion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_institucion IS 'Catálogo que resguarda los tipos de instituciones.';


--
-- Name: COLUMN tipo_institucion.id_tipo_institucion; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_institucion.id_tipo_institucion IS 'Identificador único de los tipos de instituciones.';


--
-- Name: COLUMN tipo_institucion.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_institucion.nombre IS 'Nombre del tipo de institución.';


--
-- Name: COLUMN tipo_institucion.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_institucion.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_institucion.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_institucion.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_institucion.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_institucion.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_participacion_proyecto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_participacion_proyecto (
    id_tipo_participacion_proyecto character varying(2) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_participacion_proyecto OWNER TO postgres;

--
-- Name: TABLE tipo_participacion_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_participacion_proyecto IS 'Catálogo de los tipos de participaciones en los proyectos.';


--
-- Name: COLUMN tipo_participacion_proyecto.id_tipo_participacion_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_participacion_proyecto.id_tipo_participacion_proyecto IS 'Catálogo de los tipos de participaciones de los proyectos.';


--
-- Name: COLUMN tipo_participacion_proyecto.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_participacion_proyecto.nombre IS 'Nombre de los tipos de participaciones de los proyectos.';


--
-- Name: COLUMN tipo_participacion_proyecto.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_participacion_proyecto.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_participacion_proyecto.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_participacion_proyecto.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_participacion_proyecto.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_participacion_proyecto.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Name: tipo_proyecto; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_proyecto (
    id_tipo_proyecto integer NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);


ALTER TABLE public.tipo_proyecto OWNER TO postgres;

--
-- Name: TABLE tipo_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_proyecto IS 'Catálogo de los tipos de proyecto.';


--
-- Name: COLUMN tipo_proyecto.id_tipo_proyecto; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_proyecto.id_tipo_proyecto IS 'Identificador único de los tipos de proyectos.';


--
-- Name: COLUMN tipo_proyecto.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_proyecto.nombre IS 'Nombre del tipo del proyecto.';


--
-- Name: COLUMN tipo_proyecto.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_proyecto.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_proyecto.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_proyecto.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_proyecto.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_proyecto.updated_at IS 'Fecha y hora de última modificación del registro.';


ALTER TABLE public.tipo_proyecto ALTER COLUMN id_tipo_proyecto ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tipo_proyecto_id_tipo_proyecto_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tipo_tesis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_tesis (
    id_tipo_tesis character varying(3) NOT NULL,
    nombre character varying(255),
    activo character varying(1),
    created_at date NOT NULL,
    updated_at date
);

CREATE TABLE public.personas_periodos (
    id_personas_periodos integer GENERATED BY DEFAULT AS IDENTITY,
    id_persona integer NOT NULL,
    fecha_desde date NOT NULL,
    fecha_hasta date NOT NULL,
    dias integer NOT NULL,
    updated_at date,
    CONSTRAINT personas_periodos_pkey PRIMARY KEY (id_personas_periodos)
);

ALTER TABLE public.tipo_tesis OWNER TO postgres;

--
-- Name: TABLE tipo_tesis; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.tipo_tesis IS 'Catálogo que resguarda los diferentes tipos de tesis.';


--
-- Name: COLUMN tipo_tesis.id_tipo_tesis; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_tesis.id_tipo_tesis IS 'Identificador único del tipo de tesis.';


--
-- Name: COLUMN tipo_tesis.nombre; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_tesis.nombre IS 'Nombre de los diferentes tipos de tesis.';


--
-- Name: COLUMN tipo_tesis.activo; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_tesis.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';


--
-- Name: COLUMN tipo_tesis.created_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_tesis.created_at IS 'Fecha y hora de creación del registro.';


--
-- Name: COLUMN tipo_tesis.updated_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.tipo_tesis.updated_at IS 'Fecha y hora de última modificación del registro.';


--
-- Data for Name: alcance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alcance (id_alcance, nombre, activo, verificacion, created_at, updated_at) FROM stdin;
CAP	Capítulo de un Libro	S	O	2024-12-13	\N
EDC	Edición Crítica	S	O	2024-12-13	\N
EPI	Epílogo	S	O	2024-12-13	\N
GUI	Guideline	S	RO	2024-12-13	\N
INT	Introducción	S	O	2024-12-13	\N
COM	Libro Completo	S	O	2024-12-13	\N
MAP	Mapa	S	O	2024-12-13	\N
PRE	Prefacio	S	O	2024-12-13	\N
PRP	Proceedings Paper	S	RO	2024-12-13	\N
PRO	Prólogo	S	O	2024-12-13	\N
OPR	Otros Preliminares	S	O	2024-12-13	\N
RLC	Reimpresión Libro Completo	S	O	2024-12-13	\N
MIE	Memoria en Extenso	S	RO	2024-12-13	\N
ABP	Abstract of Published Item	S	R	2024-12-13	\N
AER	Art Exhibit Review	S	R	2024-12-13	\N
ART	Article	S	R	2024-12-13	\N
BIB	Bibliography	S	R	2024-12-13	\N
BIO	Biographical-Item	S	R	2024-12-13	\N
CRC	Correction	S	R	2024-12-13	\N
CRA	Correction, Addition	S	R	2024-12-13	\N
DIS	Discussion	S	R	2024-12-13	\N
EDM	Editorial Material	S	R	2024-12-13	\N
FIC	Fiction, Creative Prose	S	R	2024-12-13	\N
FIL	Film Review	S	R	2024-12-13	\N
LET	Letter	S	R	2024-12-13	\N
MTA	Meeting Abstract	S	R	2024-12-13	\N
MTS	Meeting Summary	S	R	2024-12-13	\N
MPR	Music Performance Review	S	R	2024-12-13	\N
MSC	Music Score	S	R	2024-12-13	\N
MSR	Music Score Review	S	R	2024-12-13	\N
NWI	News Item	S	R	2024-12-13	\N
NOT	Note	S	R	2024-12-13	\N
POE	Poetry	S	R	2024-12-13	\N
RCR	Record Review	S	R	2024-12-13	\N
REP	Reprint	S	R	2024-12-13	\N
REV	Review	S	R	2024-12-13	\N
\.


--
-- Data for Name: alcance_reportes_tecnicos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alcance_reportes_tecnicos (id_alcance_reportes_tecnicos, nombre, activo, created_at, updated_at) FROM stdin;
DTE	Reporte Técnico	S	2024-12-13	\N
\.


--
-- Data for Name: alumno; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno (numero_cuenta_alumno, nombre, primer_apellido, segundo_apellido, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: ambito; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ambito (id_ambito, nombre, activo, created_at, updated_at) FROM stdin;
INL	Internacional	S	2025-04-01	\N
NAL	Nacional	S	2025-04-01	\N
RAL	Regional	S	2025-04-01	\N
LAL	Local	S	2025-04-01	\N
TAL	Institucional	S	2025-04-01	\N
INT	Interno	S	2025-04-01	\N
PUB	Público	S	2025-04-01	\N
\.


--
-- Data for Name: area; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.area (nombre, activo, created_at, updated_at) FROM stdin;
Biología y Química	S	2026-02-25	\N
Biotecnología y Ciencias Agropecuarias	S	2026-02-25	\N
Ciencias Físico Matemáticas y de la Tierra	S	2026-02-25	\N
Ciencias Sociales	S	2026-02-25	\N
Definir	S	2026-02-25	\N
Humanidades, Artes y Ciencias de la Conducta	S	2026-02-25	\N
Ingeniería	S	2026-02-25	\N
Medicina y Ciencias de la Salud	S	2026-02-25	\N
Multidisciplinaria	S	2026-02-25	\N
Actividades deportivas	S	2026-02-25	\N
Actuaría	S	2026-02-25	\N
Administración	S	2026-02-25	\N
Administración pública	S	2026-02-25	\N
Agronomía	S	2026-02-25	\N
Antropología	S	2026-02-25	\N
Arquitectura	S	2026-02-25	\N
Arte dramático y teatro	S	2026-02-25	\N
Artes plásticas	S	2026-02-25	\N
Artes visuales	S	2026-02-25	\N
Astronomía	S	2026-02-25	\N
Biblioteconomía y archivonomía	S	2026-02-25	\N
Biología	S	2026-02-25	\N
Biología ambiental Aeromicología	S	2026-02-25	\N
Biología celular	S	2026-02-25	\N
Biología marina	S	2026-02-25	\N
Biología molecular	S	2026-02-25	\N
Biología Molecular de Plantas	S	2026-02-25	\N
Biomedicina	S	2026-02-25	\N
Bioquímica	S	2026-02-25	\N
Biotecnología	S	2026-02-25	\N
Botánica	S	2026-02-25	\N
Ciencia política	S	2026-02-25	\N
Ciencias de la atmósfera	S	2026-02-25	\N
Ciencias de la computación	S	2026-02-25	\N
Ciencias de la cultura	S	2026-02-25	\N
Ciencias de la información	S	2026-02-25	\N
Ciencias de la Salud	S	2026-02-25	\N
Ciencias de la salud y ambiente	S	2026-02-25	\N
Ciencias de la Tierra	S	2026-02-25	\N
Ciencias del mar y limnología	S	2026-02-25	\N
Ciencias y servicios de la salud	S	2026-02-25	\N
Cinematografía	S	2026-02-25	\N
Comunicación	S	2026-02-25	\N
Comunicación gráfica	S	2026-02-25	\N
Demografía	S	2026-02-25	\N
Derecho y jurisprudencia	S	2026-02-25	\N
Desarrollo Regional e Internacional	S	2026-02-25	\N
Desarrollo rural, administración agropecuaria	S	2026-02-25	\N
Diseño gráfico	S	2026-02-25	\N
Ecología	S	2026-02-25	\N
Ecología evolutiva	S	2026-02-25	\N
Ecología y medio ambiente	S	2026-02-25	\N
Economía	S	2026-02-25	\N
Educación	S	2026-02-25	\N
Energía	S	2026-02-25	\N
Enfermería	S	2026-02-25	\N
Enseñanza de idiomas	S	2026-02-25	\N
Entomología	S	2026-02-25	\N
Español	S	2026-02-25	\N
Estadística	S	2026-02-25	\N
Estado sólido	S	2026-02-25	\N
Estéticas	S	2026-02-25	\N
Estudios de la Ciencia	S	2026-02-25	\N
Estudios latinoamericanos	S	2026-02-25	\N
Farmacia	S	2026-02-25	\N
Farmacognosia	S	2026-02-25	\N
Filología	S	2026-02-25	\N
Filosofía	S	2026-02-25	\N
Física	S	2026-02-25	\N
Física matemática	S	2026-02-25	\N
Fisicoquímica	S	2026-02-25	\N
Fisiología	S	2026-02-25	\N
Fisiología Vegetal	S	2026-02-25	\N
Genética	S	2026-02-25	\N
Geofísica	S	2026-02-25	\N
Geografía	S	2026-02-25	\N
Geología	S	2026-02-25	\N
Geoquímica	S	2026-02-25	\N
Historia	S	2026-02-25	\N
Historia del arte	S	2026-02-25	\N
Historia económica	S	2026-02-25	\N
Ingeniería ambiental	S	2026-02-25	\N
Ingeniería biomédica	S	2026-02-25	\N
Ingeniería civil	S	2026-02-25	\N
Ingeniería de cómputo y sistemas	S	2026-02-25	\N
Ingeniería de comunicaciones electrónica y control	S	2026-02-25	\N
Ingeniería de Materiales	S	2026-02-25	\N
Ingeniería eléctrica y electrónica	S	2026-02-25	\N
Ingeniería en alimentos	S	2026-02-25	\N
Ingeniería en Sistemas	S	2026-02-25	\N
Ingeniería industrial	S	2026-02-25	\N
Ingeniería marina y portuaria	S	2026-02-25	\N
Ingeniería mecánica	S	2026-02-25	\N
Ingeniería química	S	2026-02-25	\N
Ingeniería química metalúrgica	S	2026-02-25	\N
Inmunología	S	2026-02-25	\N
Inmunología de Virus	S	2026-02-25	\N
Letras modernas - inglés	S	2026-02-25	\N
Lingüística	S	2026-02-25	\N
Literatura	S	2026-02-25	\N
Literaturas	S	2026-02-25	\N
Matemáticas	S	2026-02-25	\N
Materiales	S	2026-02-25	\N
Medicina	S	2026-02-25	\N
Medicina veterinaria	S	2026-02-25	\N
Microbiología	S	2026-02-25	\N
Multidisciplinario estudios regionales internacionales y culturales	S	2026-02-25	\N
Música	S	2026-02-25	\N
Neurociencias	S	2026-02-25	\N
Odontología	S	2026-02-25	\N
Parasitología	S	2026-02-25	\N
Pedagogía	S	2026-02-25	\N
Psicofisiología	S	2026-02-25	\N
Psicología	S	2026-02-25	\N
Química	S	2026-02-25	\N
Química inorgánica	S	2026-02-25	\N
Relaciones internacionales	S	2026-02-25	\N
Reproducción animal	S	2026-02-25	\N
Sociología	S	2026-02-25	\N
Tecnología de alimentos	S	2026-02-25	\N
Toxicología de los solventes inhalables	S	2026-02-25	\N
Toxicología Genética y Ambiental	S	2026-02-25	\N
Zootecnia	S	2026-02-25	\N
Cine y Guion Cinematografico	S	2026-02-25	\N
Cine y Video	S	2026-02-25	\N
Composicion de Musica Contemporanea de Concierto, Acustica y/o con Medios Electronicos	S	2026-02-25	\N
Composicion en otros Generos	S	2026-02-25	\N
Contemporanea	S	2026-02-25	\N
Direccion Escenica de Teatro y Opera	S	2026-02-25	\N
Ensayo	S	2026-02-25	\N
Escultura	S	2026-02-25	\N
Fotografia	S	2026-02-25	\N
Grafica	S	2026-02-25	\N
Guion Cinematografico	S	2026-02-25	\N
Medios Alternativos	S	2026-02-25	\N
Medios Tradicionales	S	2026-02-25	\N
Multimedia y Video	S	2026-02-25	\N
Narrativa	S	2026-02-25	\N
Narrativa Grafica	S	2026-02-25	\N
Pintura	S	2026-02-25	\N
Poesia	S	2026-02-25	\N
Traduccion Literaria	S	2026-02-25	\N
\.

--
-- Data for Name: calidad_de_publicaciones_autores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calidad_de_publicaciones_autores (id_calidad_de_publicaciones_autores, nombre, activo, created_at, updated_at) FROM stdin;
AU	Autor	S	2024-12-13	\N
CL	Colaborador	S	2024-12-13	\N
CO	Coordinador	S	2024-12-13	\N
ED	Editor	S	2024-12-13	\N
CM	Compilador	S	2024-12-13	\N
TR	Traductor	S	2024-12-13	\N
CA	Autoría Conjunta	S	2024-12-13	\N
\.


--
-- Data for Name: calidad_de_reportes_autores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calidad_de_reportes_autores (id_calidad_de_reportes_autores, nombre, activo, created_at, updated_at) FROM stdin;
AU	Autor	S	2024-12-13	\N
CL	Colaborador	S	2024-12-13	\N
ED	Editor	S	2024-12-13	\N
TR	Traductor	S	2024-12-13	\N
\.


--
-- Data for Name: calidad_de_tesis_participantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calidad_de_tesis_participantes (id_calidad_de_tesis_participantes, nombre, activo, created_at, updated_at) FROM stdin;
AU	Autor	S	2024-12-13	\N
DI	Director	S	2024-12-13	\N
AS	Asesor	S	2024-12-13	\N
TU	Tutor	S	2024-12-13	\N
SE	Sinodal de Examen	S	2024-12-13	\N
MJ	Miembro del Jurado	S	2024-12-13	\N
\.


--
-- Data for Name: categoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categoria (id_categoria, nombre, activo, created_at, updated_at) FROM stdin;
1	PROFESOR	S	2024-12-13	\N
2	DOCENTE	S	2024-12-13	\N
3	VISITANTE	S	2024-12-13	\N
4	EMERITO	S	2024-12-13	\N
5	TITULAR	S	2024-12-13	\N
6	ASOCIADO	S	2024-12-13	\N
7	ENSEÑANZA MEDIA SUPERIOR	S	2024-12-13	\N
8	INVESTIGADOR	S	2024-12-13	\N
9	ASIGNATURA	S	2024-12-13	\N
10	AUXILIAR	S	2024-12-13	\N
CC	CÁTEDRA CONACYT	S	2024-12-13	\N
F	FUNCIONARIO	S	2024-12-13	\N
PD	POSDOCTOR	S	2024-12-13	\N
\.


--
-- Data for Name: categoria_especifica; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categoria_especifica (id_categoria_especifica, nombre, activo, created_at, updated_at) FROM stdin;
0001	A	S	2024-12-13	\N
0002	B	S	2024-12-13	\N
0003	C	S	2024-12-13	\N
0032	POSDOCTOR	S	2024-12-13	\N
0033	CÁTEDRA CONACYT	S	2024-12-13	\N
\.


--
-- Data for Name: clase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clase (id_clase, nombre, activo, created_at, updated_at) FROM stdin;
A01	AGRICULTURE; FORESTRY; ANIMAL HUSBANDRY; HUNTING; TRAPPING; FISHING FOODSTUFFS; TOBACCO	S	2025-04-07	\N
A21	BAKING; EQUIPMENT FOR MAKING OR PROCESSING DOUGHS; DOUGHS FOR BAKING	S	2025-04-07	\N
A23	FOODS OR FOODSTUFFS; THEIR TREATMENT, NOT COVERED BY OTHER CLASSES	S	2025-04-07	\N
A47	FURNITURE; DOMESTIC ARTICLES OR APPLIANCES; COFFEE MILLS; SPICE MILLS; SUCTION CLEANERS IN GENERAL	S	2025-04-07	\N
A61	MEDICAL OR VETERINARY SCIENCE; HYGIENE	S	2025-04-07	\N
A62		S	2025-04-07	\N
A63		S	2025-04-07	\N
B01	PHYSICAL OR CHEMICAL PROCESSES OR APPARATUS IN GENERAL	S	2025-04-07	\N
B03		S	2025-04-07	\N
B05		S	2025-04-07	\N
B08		S	2025-04-07	\N
B09		S	2025-04-07	\N
B21		S	2025-04-07	\N
B22		S	2025-04-07	\N
B24		S	2025-04-07	\N
B25	HAND TOOLS; PORTABLE POWER-DRIVEN TOOLS; HANDLES FOR HAND IMPLEMENTS; WORKSHOP EQUIPMENT; MANIPULATORS	S	2025-04-07	\N
B26	HAND CUTTING TOOLS; CUTTING; SEVERING	S	2025-04-07	\N
B28		S	2025-04-07	\N
B29	WORKING OF PLASTICS; WORKING OF SUBSTANCES IN A PLASTIC STATE IN GENERAL	S	2025-04-07	\N
B30		S	2025-04-07	\N
B31		S	2025-04-07	\N
B32		S	2025-04-07	\N
B41	PRINTING; LINING MACHINES; TYPEWRITERS; STAMPS	S	2025-04-07	\N
B60		S	2025-04-07	\N
B62	LAND VEHICLES FOR TRAVELLING OTHERWISE THAN ON RAILS	S	2025-04-07	\N
B64	AIRCRAFT; AVIATION; COSMONAUTICS	S	2025-04-07	\N
B65	CONVEYING; PACKING; STORING; HANDLING THIN OR FILAMENTARY MATERIAL	S	2025-04-07	\N
B66		S	2025-04-07	\N
B67		S	2025-04-07	\N
B82	NANO-TECHNOLOGY	S	2025-04-07	\N
C01	INORGANIC CHEMISTRY	S	2025-04-07	\N
C02	TREATMENT OF WATER, WASTE WATER, SEWAGE, OR SLUDGE	S	2025-04-07	\N
C03		S	2025-04-07	\N
C04	CEMENTS; CONCRETE; ARTIFICIAL STONE; CERAMICS; REFRACTORIES	S	2025-04-07	\N
C05		S	2025-04-07	\N
C07	ORGANIC CHEMISTRY	S	2025-04-07	\N
C08	ORGANIC MACROMOLECULAR COMPOUNDS; THEIR PREPARATION OR CHEMICAL WORKING-UP; COMPOSITIONS BASED THEREON	S	2025-04-07	\N
C09	DYES; PAINTS; POLISHES; NATURAL RESINS; ADHESIVES; COMPOSITIONS NOT OTHERWISE PROVIDED FOR; APPLICATIONS OF MATERIALS NOT OTHERWISE PROVIDED FOR	S	2025-04-07	\N
C10	PETROLEUM, GAS OR COKE INDUSTRIES; TECHNICAL GASES CONTAINING CARBON MONOXIDE; FUELS; LUBRICANTS; PEAT	S	2025-04-07	\N
C11	ANIMAL OR VEGETABLE OILS, FATS, FATTY SUBSTANCES OR WAXES; FATTY ACIDS THEREFROM; DETERGENTS; CANDLES	S	2025-04-07	\N
C12	BIOCHEMISTRY; BEER; SPIRITS; WINE; VINEGAR; MICROBIOLOGY; ENZYMOLOGY; MUTATION OR GENETIC ENGINEERING	S	2025-04-07	\N
C13		S	2025-04-07	\N
C21		S	2025-04-07	\N
C22	METALLURGY; FERROUS OR NON-FERROUS ALLOYS; TREATMENT OF ALLOYS OR NON-FERROUS METALS	S	2025-04-07	\N
C23	COATING METALLIC MATERIAL; COATING MATERIAL WITH METALLIC MATERIAL; CHEMICAL SURFACE TREATMENT; DIFFUSION TREATMENT OF METALLIC MATERIAL; COATING BY VACUUM EVAPORATION, BY SPUTTERING, BY ION IMPLANTAT	S	2025-04-07	\N
C25		S	2025-04-07	\N
C30	CRYSTAL GROWTH	S	2025-04-07	\N
E02		S	2025-04-07	\N
E03		S	2025-04-07	\N
E04	BUILDING	S	2025-04-07	\N
E21	EARTH OR ROCK DRILLING; MINING	S	2025-04-07	\N
F03		S	2025-04-07	\N
F04	POSITIVE-DISPLACEMENT MACHINES FOR LIQUIDS; PUMPS FOR LIQUIDS OR ELASTIC FLUIDS	S	2025-04-07	\N
F15	FLUID-PRESSURE ACTUATORS; HYDRAULICS OR PNEUMATICS IN GENERAL	S	2025-04-07	\N
F16		S	2025-04-07	\N
F21		S	2025-04-07	\N
F24	HEATING; RANGES; VENTILATING	S	2025-04-07	\N
F25	REFRIGERATION OR COOLING; COMBINED HEATING AND REFRIGERATION SYSTEMS; HEAT PUMP SYSTEMS; MANUFACTURE OR STORAGE OF ICE; LIQUEFACTION OR SOLIDIFICATION OF GASES	S	2025-04-07	\N
F26		S	2025-04-07	\N
G01	MEASURING; TESTING	S	2025-04-07	\N
G02	OPTICS	S	2025-04-07	\N
G05	CONTROLLING; REGULATING	S	2025-04-07	\N
G06	COMPUTING; CALCULATING; COUNTING	S	2025-04-07	\N
G09		S	2025-04-07	\N
G16		S	2025-04-07	\N
G21		S	2025-04-07	\N
H01	BASIC ELECTRIC ELEMENTS	S	2025-04-07	\N
H02	GENERATION, CONVERSION, OR DISTRIBUTION OF ELECTRIC POWER	S	2025-04-07	\N
H03		S	2025-04-07	\N
H04	ELECTRIC COMMUNICATION TECHNIQUE	S	2025-04-07	\N
H05	ELECTRIC TECHNIQUES NOT OTHERWISE PROVIDED FOR	S	2025-04-07	\N
\.


--
-- Data for Name: convocatoria_estimulos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.convocatoria_estimulos (id_convocatoria_estimulos, nombre, activo, updated_at, created_at) FROM stdin;
PE	PASPA EXTRANJERO	S	2024-12-13	\N
PN	PASPA NACIONAL	S	2024-12-13	\N
FC	FUNCAR	S	2024-12-13	\N
CU	CSIC-UNAM	S	2024-12-13	\N
\.


--
-- Data for Name: convocatoria_proyectos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.convocatoria_proyectos (nombre, activo, created_at, updated_at) FROM stdin;
Presupuesto de la UNAM asignado a la Dependencia	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Ingresos Propios	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, ONG'S o Fundaciones Nacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Otras Universidades, Centros o Institutos Nacionales, ONG'S o Fundaciones Nacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Otras Universidades, Centros o Institutos Nacionales, Ingresos Propios	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Recursos CONACYT	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Otras Universidades, Centros o Institutos Nacionales, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Sector Privado	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Sector Público (Federal, Estatal o Municipal)	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Sector Público (Federal, Estatal o Municipal), Ingresos Propios	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Recursos CONACYT	S	2024-12-13	\N
Recursos CONACYT, Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Recursos CONACYT, Sector Privado	S	2024-12-13	\N
Recursos CONACYT, Sector Público (Federal, Estatal o Municipal)	S	2024-12-13	\N
Recursos CONACYT, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Recursos INFOCAB	S	2024-12-13	\N
Recursos PAPIIT	S	2024-12-13	\N
Recursos PAPIME	S	2024-12-13	\N
Recursos PAPIME, Ingresos Propios	S	2024-12-13	\N
Sector Privado	S	2024-12-13	\N
Sector Privado, Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Sector Público (Federal, Estatal o Municipal), Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Sector Público (Federal, Estatal o Municipal)	S	2024-12-13	\N
Sector Público (Federal, Estatal o Municipal), Sector Privado	S	2024-12-13	\N
Sector Público (Federal, Estatal o Municipal), Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
ONG'S o Fundaciones Nacionales, Ingresos Propios	S	2024-12-13	\N
Otras Universidades, Centros o Institutos Nacionales, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Recursos CONACYT, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Recursos PAPIIT	S	2024-12-13	\N
Recursos CONAHCyT	S	2024-12-13	\N
Recursos CONAHCyT, Sector Público (Federal, Estatal o Municipal)	S	2024-12-13	\N
Recursos CONAHCyT, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Recursos CONACYT, Sector Público (Federal, Estatal o Municipal), Otras Universidades, Centros o Institutos Nacionales, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Recursos CONAHCyT	S	2024-12-13	\N
Presupuesto de la UNAM asignado a la Dependencia, Sector Público (Federal, Estatal o Municipal), Sector Privado, Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Recursos CONAHCyT, Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
Sector Público (Federal, Estatal o Municipal), ONG'S o Fundaciones Nacionales, Universidades, Centros, Institutos u Organismos Internacionales	S	2024-12-13	\N
Ingresos Propios	S	2024-12-13	\N
ONG'S o Fundaciones Nacionales	S	2024-12-13	\N
Otras Universidades, Centros o Institutos Nacionales	S	2024-12-13	\N
\.


--
-- Data for Name: coordinacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coordinacion (id_coordinacion, nombre, activo, created_at, updated_at) FROM stdin;
BAC	Bachillerato	S	2024-12-13	\N
CHH	Coordinación de Humanidades	S	2024-12-13	\N
CIC	Coordinación de la Investigación Científica	S	2024-12-13	\N
FAE	Facultades y Escuelas	S	2024-12-13	\N
OTR	Otros	S	2024-12-13	\N
\.


--
-- Data for Name: dedicacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dedicacion (id_dedicacion, nombre, activo, created_at, updated_at) FROM stdin;
MT	Medio Tiempo	S	2024-12-13	\N
TC	Tiempo Completo	S	2024-12-13	\N
TP	Tiempo Parcial	S	2024-12-13	\N
\.


--
-- Data for Name: disciplina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disciplina (nombre, activo, created_at, updated_at) FROM stdin;
ACTIVIDADES COLEGIADAS	S	2024-12-13	\N
ACTIVIDADES DE INNOVACION, CREATIVIDAD	S	2024-12-13	\N
ACTIVIDADES DE INTERCAMBIO ACADEMICO	S	2024-12-13	\N
ACTIVIDADES EXTRACURRICULARES	S	2024-12-13	\N
ADMINISTRACION	S	2024-12-13	\N
ADMINISTRACION PUBLICA	S	2024-12-13	\N
AGROFORESTERIA	S	2024-12-13	\N
AGRONOMIA	S	2024-12-13	\N
ANALISIS CULTURAL	S	2024-12-13	\N
ANTROPOLOGIA	S	2024-12-13	\N
ANTROPOLOGIA CULTURAL	S	2024-12-13	\N
ANTROPOLOGIA CULTURAL, HISTORIA	S	2024-12-13	\N
ANTROPOLOGIA FISICA	S	2024-12-13	\N
ANTROPOLOGIA FISICA, GERONTOLOGIA	S	2024-12-13	\N
ANTROPOLOGIA MEDICA	S	2024-12-13	\N
ANTROPOLOGIA MOLECULAR	S	2024-12-13	\N
ANTROPOLOGIA SOCIAL	S	2024-12-13	\N
AREA DE LAS CIENCIAS BIOLOGICAS, QUIMICAS, DE LA SALUD	S	2024-12-13	\N
ARQUEOLOGIA	S	2024-12-13	\N
ARQUEOMETRIA	S	2024-12-13	\N
ARQUITECTURA	S	2024-12-13	\N
ARQUITECTURA, URBANISMO	S	2024-12-13	\N
ARTE DRAMATICO, TEATRO	S	2024-12-13	\N
ARTE, CIENCIAS	S	2024-12-13	\N
ARTES PLASTICAS	S	2024-12-13	\N
ARTES PLASTICAS, VISUALES	S	2024-12-13	\N
ARTES VISUALES	S	2024-12-13	\N
ASTROBIOLOGIA	S	2024-12-13	\N
ASTROBIOLOGIA, FISICA DE RADIACIONES	S	2024-12-13	\N
ASTRONOMIA	S	2024-12-13	\N
BIBLIOTECONOMIA, ARCHIVONOMIA	S	2024-12-13	\N
BIOCLIMATOLOGIA	S	2024-12-13	\N
BIODIVERSIDAD, TOXINOLOGIA MARINA	S	2024-12-13	\N
BIOETICA	S	2024-12-13	\N
BIOFISICA	S	2024-12-13	\N
BIOFISICA MOLECULAR	S	2024-12-13	\N
BIOLOGIA	S	2024-12-13	\N
BIOLOGIA AMBIENTAL	S	2024-12-13	\N
BIOLOGIA CELULAR	S	2024-12-13	\N
BIOLOGIA CELULAR, MICROBIOLOGIA	S	2024-12-13	\N
BIOLOGIA COMPUTACIONAL	S	2024-12-13	\N
BIOLOGIA DE SISTEMAS	S	2024-12-13	\N
BIOLOGIA DEL DESARROLLO	S	2024-12-13	\N
BIOLOGIA MOLECULAR, GENETICA	S	2024-12-13	\N
BIOLOGIA TEORICA	S	2024-12-13	\N
BIOLOGIA, BOTANICA, ZOOLOGIA	S	2024-12-13	\N
BIOMATERIALES	S	2024-12-13	\N
BIOMEDICINA	S	2024-12-13	\N
BIOMETEOROLOGIA	S	2024-12-13	\N
BIOQUIMICA	S	2024-12-13	\N
BIOQUIMICA, BIOLOGIA MOLECULAR, GENETICA	S	2024-12-13	\N
BIOQUIMICA, BIOLOGIA MOLECULAR, GENETICA, GENOMICA	S	2024-12-13	\N
BIOTECNOLOGIA	S	2024-12-13	\N
BIOTECNOLOGIA, GENOMICA	S	2024-12-13	\N
BOTANICA	S	2024-12-13	\N
CATALISIS	S	2024-12-13	\N
CIENCIA COGNITIVA, EDUCACION	S	2024-12-13	\N
CIENCIA DE LOS MATERIALES	S	2024-12-13	\N
CIENCIA POLITICA	S	2024-12-13	\N
CIENCIAS AMBIENTALES	S	2024-12-13	\N
CIENCIAS BIOMEDICAS	S	2024-12-13	\N
CIENCIAS DE LA ATMOSFERA	S	2024-12-13	\N
CIENCIAS DE LA COMPUTACION	S	2024-12-13	\N
CIENCIAS DE LA SALUD	S	2024-12-13	\N
CIENCIAS DE LA TIERRA	S	2024-12-13	\N
CIENCIAS DE LA VIDA	S	2024-12-13	\N
CIENCIAS DE LOS MATERIALES	S	2024-12-13	\N
CIENCIAS ESPACIALES	S	2024-12-13	\N
CINEMATOGRAFIA	S	2024-12-13	\N
COMUNICACION	S	2024-12-13	\N
DEMOGRAFIA	S	2024-12-13	\N
DERECHO	S	2024-12-13	\N
DESARROLLO RURAL	S	2024-12-13	\N
DISEÑO GRAFICO	S	2024-12-13	\N
DISEÑO INDUSTRIAL	S	2024-12-13	\N
ECOFISIOLOGIA	S	2024-12-13	\N
ECOLOGIA	S	2024-12-13	\N
ECOLOGIA HUMANA	S	2024-12-13	\N
ECOLOGIA MICROBIANA DEL SUELO	S	2024-12-13	\N
ECOLOGIA MOLECULAR	S	2024-12-13	\N
ECOLOGIA QUIMICA	S	2024-12-13	\N
ECOLOGIA, EVOLUCION	S	2024-12-13	\N
ECONOMIA	S	2024-12-13	\N
Educación	S	2024-12-13	\N
Energía y Cambio Climático	S	2024-12-13	\N
ENFERMERIA	S	2024-12-13	\N
ENFERMERIA SOCIAL	S	2024-12-13	\N
ENFERMERIA, INGENIERIA EN COMPUTACION	S	2024-12-13	\N
ENFOQUE DE SISTEMAS	S	2024-12-13	\N
EPIDEMIOLOGIA	S	2024-12-13	\N
EPIDEMIOLOGIA CLINICA	S	2024-12-13	\N
ESTADISTICA	S	2024-12-13	\N
ESTUDIOS CULTURALES	S	2024-12-13	\N
ESTUDIOS DE EDUCACION SUPERIOR, CIENCIA, GENERO	S	2024-12-13	\N
ESTUDIOS DE GENERO	S	2024-12-13	\N
ESTUDIOS DE GENERO, CIENCIA	S	2024-12-13	\N
ESTUDIOS DE LA CIENCIA, LA TECNOLOGIA	S	2024-12-13	\N
ESTUDIOS LATINOAMERICANOS	S	2024-12-13	\N
ESTUDIOS LATINOAMERICANOS, SOCIOLOGIA	S	2024-12-13	\N
ESTUDIOS SOCIALES DE LA CIENCIA	S	2024-12-13	\N
ESTUDIOS TRANSDISCIPLINARIOS	S	2024-12-13	\N
ETNOECOLOGIA	S	2024-12-13	\N
ETNOFARMACOLOGIA	S	2024-12-13	\N
ETNOSOCIOLOGIA, EPISTEMOLOGIA	S	2024-12-13	\N
ETOLOGIA	S	2024-12-13	\N
EVOLUCION	S	2024-12-13	\N
FARMACIA, FARMACOLOGIA	S	2024-12-13	\N
FARMACOLOGIA, TOXICOLOGIA	S	2024-12-13	\N
FILOLOGIA	S	2024-12-13	\N
FILOSOFIA	S	2024-12-13	\N
FILOSOFIA SOCIAL	S	2024-12-13	\N
FISICA	S	2024-12-13	\N
FISICA ATOMICA, MOLECULAR	S	2024-12-13	\N
FISICA ATOMICA, MOLECULAR, OPTICA EXPERIMENTALES	S	2024-12-13	\N
FISICOQUIMICA DE SUPERFICIES	S	2024-12-13	\N
FISICOQUIMICA, QUIMICA ANALITICA	S	2024-12-13	\N
FISIOLOGIA	S	2024-12-13	\N
FISIOLOGIA VEGETAL	S	2024-12-13	\N
FOTOBIOLOGIA	S	2024-12-13	\N
GENATICA TOXICOLAGICA	S	2024-12-13	\N
GEOECOLOGIA	S	2024-12-13	\N
GEOGRAFIA	S	2024-12-13	\N
GEOGRAFIA ECONOMICA	S	2024-12-13	\N
GEOGRAFIA SOCIAL	S	2024-12-13	\N
GEOGRAFIA, AMBIENTE	S	2024-12-13	\N
GESTION CULTURAL	S	2024-12-13	\N
HERMENEUTICA	S	2024-12-13	\N
HISTORIA	S	2024-12-13	\N
HISTORIA DEL ARTE	S	2024-12-13	\N
HISTORIA, COMUNICACION, CINE, LITERATURA	S	2024-12-13	\N
INFORMATICA	S	2024-12-13	\N
INGENIERIA DE SISTEMAS	S	2024-12-13	\N
INGENIERIA METALURGICA	S	2024-12-13	\N
INGENIERIA, ARTES PLASTICAS, VISUALES	S	2024-12-13	\N
INGENIERIAS	S	2024-12-13	\N
INMUNOLOGIA	S	2024-12-13	\N
INMUNOPARASITOLOGIA	S	2024-12-13	\N
INTERDISCIPLINAR	S	2024-12-13	\N
INTERDISCIPLINAR, PSICOLOGIA, ANTROPOLOGIA SOCIAL, SOCIOLOGIA	S	2024-12-13	\N
INVESTIGACION INTERDISCIPLINARIA	S	2024-12-13	\N
LIMNOLOGIA, CIENCIAS DEL MAR, PESQUERIA	S	2024-12-13	\N
LINGÜISTICA	S	2024-12-13	\N
LITERATURA	S	2024-12-13	\N
MACROMOLECULAS	S	2024-12-13	\N
MANEJO DE ECOSISTEMAS	S	2024-12-13	\N
MATEMATICAS	S	2024-12-13	\N
MATEMATICAS APLICADAS	S	2024-12-13	\N
MATERIALES	S	2024-12-13	\N
MEDICINA	S	2024-12-13	\N
MEDICINA, SALUD PUBLICA	S	2024-12-13	\N
MEDIO AMBIENTE, SOCIEDAD	S	2024-12-13	\N
MICOLOGIA	S	2024-12-13	\N
MICROBIOLOGIA	S	2024-12-13	\N
MICROBIOLOGIA, BIOQUIMICA	S	2024-12-13	\N
MICROBIOLOGIA, BIOQUIMICA, QUIMICA	S	2024-12-13	\N
MICROBIOLOGIA, QUIMICA	S	2024-12-13	\N
MODELACION MATEMATICA, COMPUTACIONAL	S	2024-12-13	\N
MULTIDISCIPLINAR	S	2024-12-13	\N
MULTIDISCIPLINAR, CIENCIAS SOCIALES	S	2024-12-13	\N
MUSICA	S	2024-12-13	\N
NEUROCIENCIAS	S	2024-12-13	\N
NEUROFISIOLOGIA	S	2024-12-13	\N
NUTRICION	S	2024-12-13	\N
ODONTOLOGIA	S	2024-12-13	\N
OPTICA	S	2024-12-13	\N
OPTOMETRIA	S	2024-12-13	\N
OTRA	S	2024-12-13	\N
PALEOECOLOGIA	S	2024-12-13	\N
PALEONTOLOGÍA	S	2024-12-13	\N
PATRIMONIO CULTURAL	S	2024-12-13	\N
PEDAGOGIA	S	2024-12-13	\N
PROCESOS INDUSTRIALES	S	2024-12-13	\N
PROSPECTIVA, SUSTENTABILIDAD, PSICOLOGIA, POLITICA, ARQUITECTURA, URBANISMO, FILOSOFIA, PEDAGOGIA	S	2024-12-13	\N
PSICOLOGIA	S	2024-12-13	\N
PSICOLOGIA DE LA SALUD	S	2024-12-13	\N
PSICOLOGIA SOCIAL	S	2024-12-13	\N
QUIMICA	S	2024-12-13	\N
QUIMICA CUANTICA	S	2024-12-13	\N
QUIMICA DE RADIACIONES	S	2024-12-13	\N
QUIMICA FARMACEUTICA	S	2024-12-13	\N
QUIMICA MEDICANAL	S	2024-12-13	\N
QUIMICA TEORICA	S	2024-12-13	\N
QUIMICA, BIOQUIMICA	S	2024-12-13	\N
RELACIONES INTERNACIONALES	S	2024-12-13	\N
SALUD EN EL TRABAJO	S	2024-12-13	\N
SOCIEDAD, AMBIENTE	S	2024-12-13	\N
SOCIOAMBIENTAL	S	2024-12-13	\N
SOCIOLOGIA	S	2024-12-13	\N
SUSTENTABILIDAD	S	2024-12-13	\N
TECNOLOGIA DE ALIMENTOS	S	2024-12-13	\N
TEORIA DE FUNCIONALES DE LA DENSIDAD, MODELADO MOLECULAR	S	2024-12-13	\N
TERMOESTADISTICA	S	2024-12-13	\N
TOXICOLOGIA	S	2024-12-13	\N
TRABAJO SOCIAL	S	2024-12-13	\N
URBANISMO	S	2024-12-13	\N
URBANISMO SOCIAL	S	2024-12-13	\N
VIRUS, CANCER	S	2024-12-13	\N
ZOOLOGIA	S	2024-12-13	\N
ZOOTECNIA, VETERINARIA, ACUACULTURA	S	2024-12-13	\N
EVOLUCION EXPERIMENTAL, MICROBIOLOGIA	S	2024-12-13	\N
BIOQUIMICA COMPUTACIONAL	S	2024-12-13	\N
QUIMICA PREBIOTICA	S	2024-12-13	\N
QUIMICA APLICADA AL PATRIMONIO CULTURAL	S	2024-12-13	\N
PARASITOLOGIA	S	2024-12-13	\N
MULTIDISCIPLINARIO	S	2024-12-13	\N
ECONOMIA, SOCIOLOGIA DE LA INNOVACION	S	2024-12-13	\N
GEOGRAFIA AMBIENTAL	S	2024-12-13	\N
GESTION AMBIENTAL	S	2024-12-13	\N
GENERO; HISTORIA DE LA EDUCACION	S	2024-12-13	\N
ESTUDIOS VISUALES	S	2024-12-13	\N
PROYECTO TRANSDICPLINARIO	S	2024-12-13	\N
HISTORIA, FILOSOFIA, LITERATURA, ARTES PLASTICAS, VISUALES	S	2024-12-13	\N
FISICA APLICADA	S	2024-12-13	\N
BIOGEOQUIMICA/GEOCRONOLOGIA/CAMBIO CLIMATICO	S	2024-12-13	\N
BIOLOGIA MATEMATICA	S	2024-12-13	\N
QUIMICA TEORICA/COMPUTACIONAL	S	2024-12-13	\N
SISTEMAS SOCIALES	S	2024-12-13	\N
PRODUCTOS NATURALES	S	2024-12-13	\N
MULTIDISCIPLINA	S	2024-12-13	\N
BIONANOTECNOLOGIA	S	2024-12-13	\N
ETNOMEDICINA, FARMACOLOGIA	S	2024-12-13	\N
PARASITOLOGIA, BIOLOGIA	S	2024-12-13	\N
FITOQUIMICA, FARMACOLOGIA	S	2024-12-13	\N
BIOLOGIA DE LA REPRODUCCION	S	2024-12-13	\N
GEOGRAFIA FISICA	S	2024-12-13	\N
SISTEMAS COMPLEJOS	S	2024-12-13	\N
GEOGRAFIA DE LOS RIESGOS	S	2024-12-13	\N
GEOGRAFIA, MANEJO DE RECURSOS	S	2024-12-13	\N
DESARROLLO SUSTENTABLE	S	2024-12-13	\N
SOCIOECONOMIA	S	2024-12-13	\N
DERECHOS HUMANOS	S	2024-12-13	\N
MEDICINA NUCLEAR E IMAGEN MOLECULAR	S	2024-12-13	\N
CONTABILIDAD	S	2024-12-13	\N
DESARROLLO, GESTION INTERCULTURALES	S	2024-12-13	\N
GEOLOGÍA	S	2024-12-13	\N
CIENCIAS DE LA COMPLEJIDAD	S	2024-12-13	\N
LINEA TEMATICA : ACTIVIDADES COLEGIADAS	S	2024-12-13	\N
LINEA TEMATICA : ACTIVIDADES DE INNOVACION, CREATIVIDAD	S	2024-12-13	\N
LINEA TEMATICA : ACTIVIDADES DE INTERCAMBIO ACADEMICO	S	2024-12-13	\N
LINEA TEMATICA : ACTIVIDADES EXTRACURRICULARES	S	2024-12-13	\N
ANTROPOLOGIA FISICA, GERONTOLOGIA	S	2024-12-13	\N
FISICOQUIMICA	S	2024-12-13	\N
GENETICA TOXICOLOGICA	S	2024-12-13	\N
PALEONTOLOGIA	S	2024-12-13	\N
RADIOFARMACIA	S	2024-12-13	\N
ANTROPOLOGIA COGNITIVA - TRANSDISCIPLINA, ANTROPOLOGIA DE LA SALUD, CIENCIAS COGNITIVAS, DISEÑO, IN	S	2024-12-13	\N
BIBLIOGRAFIA	S	2024-12-13	\N
BIOESTADISTICA	S	2024-12-13	\N
BIOLOGIA EVOLUTIVA	S	2024-12-13	\N
BIOLOGIA, PSICOLOGIA	S	2024-12-13	\N
CIENCIA DE DATOS	S	2024-12-13	\N
CIENCIAS DE LA SOSTENIBILIDAD	S	2024-12-13	\N
CIENCIAS DE LA SUSTENTABILIDAD	S	2024-12-13	\N
COMPORTAMIENTO	S	2024-12-13	\N
EDUCACION PARA LA SALUD	S	2024-12-13	\N
ESPACIALES	S	2024-12-13	\N
ESTUDIOS AMBIENTALES	S	2024-12-13	\N
ETNOBOTANICA	S	2024-12-13	\N
FISICA, BIOFISICA E INGENIERIA	S	2024-12-13	\N
GENOMICA/GENETICA	S	2024-12-13	\N
GERONTOLOGIA	S	2024-12-13	\N
GESTION DEL PATRIMONIO CULTURAL	S	2024-12-13	\N
HISTORIA DE LA CIENCIA	S	2024-12-13	\N
INGENIERIA AMBIENTAL	S	2024-12-13	\N
INGENIERIA-BIOMEDICA-FISICA QUIMICA-BIOLOGIA-MEDICINA TRASLACIONAL	S	2024-12-13	\N
INTERDICIPLINARIO	S	2024-12-13	\N
INTERDISCIPLINARIO: HISTORIA/LITERATURA/GEOGRAFIA	S	2024-12-13	\N
LITERATURA COMPARADA	S	2024-12-13	\N
MULTIDISCIPLINARIO: DISEÑO INDUSTRIAL, GRAFICO, MULTIMEDIA, ANTROPOLOGIA.	S	2024-12-13	\N
NANOTECNOLOGIA	S	2024-12-13	\N
PARTICULAS ELEMENTALES, COSMOLOGIA	S	2024-12-13	\N
PATRIMONIO DOCUMENTAL, ARCHIVO	S	2024-12-13	\N
POLITICAS PUBLICAS	S	2024-12-13	\N
PROSPECTIVA	S	2024-12-13	\N
REOLOGIA	S	2024-12-13	\N
RESTAURACION PARTICIPATIVA	S	2024-12-13	\N
Salud	S	2024-12-13	\N
SOCIOANTROPOLOGIA DE LA SALUD	S	2024-12-13	\N
SOCIOLOGIA HISTORICA	S	2024-12-13	\N
Alimentos y su producción	S	2024-12-13	\N
Aprovechamiento y protección de ecosistemas y de la biodiversidad	S	2024-12-13	\N
Aspectos normativos para la consolidación institucional	S	2024-12-13	\N
Automatización y robótica	S	2024-12-13	\N
Ciudades y desarrollo urbano	S	2024-12-13	\N
Combate a la pobreza y seguridad alimentaria	S	2024-12-13	\N
Comunicación pública de la ciencia	S	2024-12-13	\N
Conducta humana y prevención de adicciones	S	2024-12-13	\N
Conectividad informática y desarrollo de las tecnologías de la información, la comunicación y las telecomunicaciones	S	2024-12-13	\N
Consumo sustentable de energía	S	2024-12-13	\N
Desarrollo de la bioingeniería	S	2024-12-13	\N
Desarrollo de la biotecnología	S	2024-12-13	\N
Desarrollo de la genómica	S	2024-12-13	\N
Desarrollo de materiales avanzados	S	2024-12-13	\N
Desarrollo de nanomateriales y de nanotecnología	S	2024-12-13	\N
Desarrollo y aprovechamiento de energías renovables y limpias	S	2024-12-13	\N
Economía del conocimiento	S	2024-12-13	\N
Enfermedades emergentes y de importancia nacional	S	2024-12-13	\N
Estudio de las geociencias y sus aplicaciones	S	2024-12-13	\N
Estudios de astronomía y de cosmología	S	2024-12-13	\N
Estudios de física, matemáticas, química y sus aplicaciones	S	2024-12-13	\N
Estudios de política pública y de prospectiva	S	2024-12-13	\N
Gestión integral del agua, seguridad hídrica y derecho al agua	S	2024-12-13	\N
Humanidades	S	2024-12-13	\N
Ingenierías para incrementar el valor agregado en las industrias	S	2024-12-13	\N
Los océanos y su aprovechamiento	S	2024-12-13	\N
Manufactura de alta tecnología	S	2024-12-13	\N
Medicina preventiva y atención de la salud	S	2024-12-13	\N
Migraciones y asentamientos humanos	S	2024-12-13	\N
Mitigación y adaptación al cambio climático	S	2024-12-13	\N
No aplica	S	2024-12-13	\N
Por definir	S	2024-12-13	\N
Prevención de riesgos naturales	S	2024-12-13	\N
Prospección, extracción y aprovechamiento de hidrocarburos	S	2024-12-13	\N
Resiliencia frente a desastres naturales y tecnológicos	S	2024-12-13	\N
Seguridad ciudadana	S	2024-12-13	\N
Sociedad y economía digital	S	2024-12-13	\N
Agentes Tóxicos y Procesos Contaminantes	S	2024-12-13	\N
Agua	S	2024-12-13	\N
Cultura	S	2024-12-13	\N
Seguridad Humana	S	2024-12-13	\N
Sistemas Socioecológicos	S	2024-12-13	\N
Soberanía Alimentaria	S	2024-12-13	\N
Vivienda	S	2024-12-13	\N
\.

--
-- Data for Name: docencia_impartida; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.docencia_impartida (id_docencia_impartida, id_nivel_titulacion, id_entidad, id_programa_posgrados, id_asignatura_en_origen, codigo_grupo, numero_alumnos, codigo_plan_estudios, nombre_plan_estudios, codigo_asignatura, nombre_asignatura, nombre_externo, created_at, updated_at, codigo_programa, nombre_programa) FROM stdin;
\.


--
-- Data for Name: docencia_impartida_profesor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.docencia_impartida_profesor (id_docencia_impartida_profesor, id_persona, id_docencia_impartida, fecha_desde, fecha_hasta, periodo_imparte, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: entidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entidad (id_entidad, id_coordinacion, id_tipo_entidad, codigo, nombre, activo, created_at, updated_at) FROM stdin;
293	CHH	I	21601	Instituto de Investigaciones Históricas	S	2024-12-13	\N
294	CHH	O	21101	Coordinación y Consejo Técnico de Humanidades	S	2024-12-13	\N
295	CHH	C	21103	Centro de Investigaciones Interdisciplinarias en Ciencias y Humanidades	S	2024-12-13	\N
296	CHH	C	21104	Centro Universitario de Investigaciones Bibliotecológicas	S	2024-12-13	\N
297	CHH	C	21105	Centro de Investigaciones sobre América Latina y el Caribe	S	2024-12-13	\N
298	CHH	C	21106	Centro Regional de Investigaciones Multidisciplinarias de la UNAM	S	2024-12-13	\N
299	CHH	C	21107	Centro de Investigaciones sobre América del Norte	S	2024-12-13	\N
300	CHH	O	21109	Centro de Investigaciones y Estudios de Género	S	2024-12-13	\N
301	CHH	O	21111	Programa Universitario México, Nación Multicultural	S	2024-12-13	\N
302	CHH	C	21112	Centro Peninsular en Humanidades y Ciencias Sociales en Mérida, Yucatán	S	2024-12-13	\N
303	CHH	O	21113	Programa Universitario de Derechos Humanos	S	2024-12-13	\N
304	CHH	I	21200	Instituto de Investigaciones Bibliográficas	S	2024-12-13	\N
305	CHH	I	21301	Instituto de Investigaciones Económicas	S	2024-12-13	\N
306	CHH	I	21401	Instituto de Investigaciones Estéticas	S	2024-12-13	\N
307	CHH	I	21501	Instituto de Investigaciones Filosóficas	S	2024-12-13	\N
308	CHH	I	21701	Instituto de Investigaciones Jurídicas	S	2024-12-13	\N
309	CHH	I	21801	Instituto de Investigaciones Sociales	S	2024-12-13	\N
310	CHH	I	21901	Instituto de Investigaciones Filológicas	S	2024-12-13	\N
311	CHH	I	22100	Instituto de Investigaciones Antropológicas	S	2024-12-13	\N
312	CHH	I	22201	Instituto de Investigaciones sobre la Universidad y la Educación	S	2024-12-13	\N
313	CHH	I	22301	Instituto de Investigaciones Bibliotecológicas y de la Información	S	2024-12-13	\N
314	CIC	O	31101	Consejo Técnico y Coordinación de la  Investigación Científica	S	2024-12-13	\N
315	CIC	C	31102	Centro de Ciencias de la Atmósfera	S	2024-12-13	\N
316	CIC	C	31103	Centro de Ciencias Genómicas	S	2024-12-13	\N
317	CIC	C	31104	Centro de Radioastronomía y Astrofísica en Morelia, Mich.	S	2024-12-13	\N
318	CIC	C	31105	Centro de Ciencias Aplicadas y Desarrollo Tecnológico	S	2024-12-13	\N
319	CIC	C	31106	Centro de Nanociencias y Nanotecnología en la UNAM	S	2024-12-13	\N
320	CIC	C	31108	Centro de Investigación en Energía	S	2024-12-13	\N
321	CIC	C	31109	Centro de Geociencias en Juriquilla, Querétaro	S	2024-12-13	\N
322	CIC	C	31118	Centro de Física Aplicada y Tecnología Avanzada	S	2024-12-13	\N
323	CIC	C	31119	Centro de Investigaciones en Ecosistemas en Morelia, Michoacán	S	2024-12-13	\N
324	CIC	C	31121	Centro de Investigaciones en Geografía Ambiental en Morelia, Michoacán	S	2024-12-13	\N
325	CIC	C	31122	Centro de Ciencias Matemáticas, Morelia Michoacán	S	2024-12-13	\N
326	CIC	I	31200	Instituto de Astronomía	S	2024-12-13	\N
327	CIC	I	31300	Instituto de Biología	S	2024-12-13	\N
328	CIC	I	31401	Instituto de Física	S	2024-12-13	\N
329	CIC	I	31500	Instituto de Geofísica	S	2024-12-13	\N
330	CIC	I	31601	Instituto de Geografía	S	2024-12-13	\N
331	CIC	I	31700	Instituto de Geología	S	2024-12-13	\N
332	CIC	I	31801	Instituto de Investigaciones Biomédicas	S	2024-12-13	\N
333	CIC	I	31900	Instituto de Matemáticas	S	2024-12-13	\N
334	CIC	I	32101	Instituto de Química	S	2024-12-13	\N
335	CIC	I	32201	Instituto de Investigaciones en Matemáticas Aplicadas y en Sistemas	S	2024-12-13	\N
336	CIC	I	32300	Instituto de Ingeniería	S	2024-12-13	\N
337	CIC	I	32401	Instituto de Investigaciones en Materiales	S	2024-12-13	\N
338	CIC	I	32500	Instituto de Ciencias del Mar y Limnología	S	2024-12-13	\N
339	CIC	I	32601	Instituto de Fisiología Celular	S	2024-12-13	\N
340	CIC	I	32701	Instituto de Ciencias Nucleares	S	2024-12-13	\N
341	CIC	I	32801	Instituto de Biotecnología	S	2024-12-13	\N
342	CIC	I	32901	Instituto de Ecología	S	2024-12-13	\N
343	CIC	I	33101	Instituto de Neurobiología en Querétaro, Querétaro	S	2024-12-13	\N
344	CIC	I	33201	Instituto de Ciencias Físicas	S	2024-12-13	\N
345	CIC	I	33301	Instituto de Energías Renovables	S	2024-12-13	\N
346	FAE	F	41100	Facultad de Ciencias	S	2024-12-13	\N
347	FAE	F	41200	Facultad de Ciencias Políticas y Sociales	S	2024-12-13	\N
348	FAE	F	41300	Facultad de Contaduría y Administración	S	2024-12-13	\N
349	FAE	F	41400	Facultad de Derecho	S	2024-12-13	\N
350	FAE	F	41500	Facultad de Filosofia y Letras	S	2024-12-13	\N
351	FAE	F	41600	Facultad de Ingeniería	S	2024-12-13	\N
352	FAE	F	41700	Facultad de Medicina	S	2024-12-13	\N
353	FAE	F	41800	Facultad de Química	S	2024-12-13	\N
354	FAE	F	41900	Facultad de Medicina Veterinaria y Zootecnia	S	2024-12-13	\N
355	FAE	F	42100	Facultad de Odontología	S	2024-12-13	\N
356	FAE	F	42200	Facultad de Psicología	S	2024-12-13	\N
357	FAE	F	42300	Facultad de Economía	S	2024-12-13	\N
358	FAE	F	42400	Facultad de Arquitectura	S	2024-12-13	\N
359	FAE	F	42500	Facultad de Artes y Diseño	S	2024-12-13	\N
360	FAE	E	43201	Escuela Nacional de Artes Plásticas	S	2024-12-13	\N
361	FAE	E	43400	Escuela Nacional de Enfermería y Obstetricia	S	2024-12-13	\N
362	FAE	E	43501	Escuela Nacional de Música	S	2024-12-13	\N
363	FAE	E	43601	Escuela Nacional de Trabajo Social	S	2024-12-13	\N
364	FAE	F	44101	Facultad de Estudios Superiores "Cuautitlán"	S	2024-12-13	\N
365	FAE	F	44201	Facultad de Estudios Superiores "Acatlán"	S	2024-12-13	\N
366	FAE	F	44301	Facultad de Estudios Superiores "Iztacala"	S	2024-12-13	\N
367	FAE	F	44401	Facultad de Estudios Superiores "Aragón"	S	2024-12-13	\N
368	FAE	F	44501	Facultad de Estudios Superiores "Zaragoza"	S	2024-12-13	\N
369	FAE	E	44601	Escuela Nacional de Estudios Superiores, Unidad León, Guanajuato	S	2024-12-13	\N
370	FAE	E	44701	Escuela Nacional de Estudios Superiores, Unidad Morelia, Michoacán	S	2024-12-13	\N
371	BAC	O	45101	Dirección General Escuela Nacional Preparatoria	S	2024-12-13	\N
372	BAC	E	45201	Escuela Nacional Preparatoria Plantel 1 "Gabino Barreda"	S	2024-12-13	\N
373	BAC	E	45202	Escuela Nacional Preparatoria Plantel 2 "Erasmo Castellanos Quinto"	S	2024-12-13	\N
374	BAC	E	45203	Escuela Nacional Preparatoria Plantel 3 "Justo Sierra"	S	2024-12-13	\N
375	BAC	E	45204	Escuela Nacional Preparatoria Plantel 4 "Vidal Castañeda y Nájera"	S	2024-12-13	\N
376	BAC	E	45205	Escuela Nacional Preparatoria Plantel 5 "José Vasconcelos"	S	2024-12-13	\N
377	BAC	E	45206	Escuela Nacional Preparatoria Plantel 6 "Antonio Caso"	S	2024-12-13	\N
378	BAC	E	45207	Escuela Nacional Preparatoria Plantel 7 "Ezequiel A. Chávez"	S	2024-12-13	\N
379	BAC	E	45208	Escuela Nacional Preparatoria Plantel 8 "Miguel E. Schulz"	S	2024-12-13	\N
380	BAC	E	45209	Escuela Nacional Preparatoria Plantel 9 "Pedro de Alba"	S	2024-12-13	\N
381	BAC	O	47201	Dirección General de la Escuela Nacional  Colegio de Ciencias y Humanidades /Dirección	S	2024-12-13	\N
382	BAC	E	47202	Escuela Nacional Colegio de Ciencias y Humanidades "Azcapotzalco"	S	2024-12-13	\N
383	BAC	E	47203	Escuela Nacional Colegio de Ciencias y Humanidades "Naucalpan"	S	2024-12-13	\N
384	BAC	E	47204	Escuela Nacional Colegio de Ciencias y Humanidades "Vallejo"	S	2024-12-13	\N
385	BAC	E	47205	Escuela Nacional Colegio de Ciencias y Humanidades "Oriente"	S	2024-12-13	\N
386	BAC	E	47206	Escuela Nacional Colegio de Ciencias y Humanidades "Sur"	S	2024-12-13	\N
387	FAE	O	48100	Coordinación de Universidad Abierta y Educación a Distancia	S	2024-12-13	\N
388	OTR	O	51300	Coordinación de Estudios de Posgrado	S	2024-12-13	\N
389	OTR	O	52201	Dirección General de Servicios de Cómputo Académico	S	2024-12-13	\N
390	OTR	O	52301	Dirección General de Asuntos del Personal Académico	S	2024-12-13	\N
391	OTR	O	52601	Unidad para el Desarrollo de Planes y Programas	S	2024-12-13	\N
392	OTR	O	55201	Dirección General de Orientación y Servicios Educativos	S	2024-12-13	\N
393	OTR	O	56201	Dirección General de Actividades Deportivas y Recreativas	S	2024-12-13	\N
394	OTR	O	56401	Dirección General de Bibliotecas	S	2024-12-13	\N
395	OTR	O	61101	Coordinación de Difusión Cultural	S	2024-12-13	\N
396	OTR	C	61201	Centro de Enseñanza de Lenguas Extranjeras	S	2024-12-13	\N
397	OTR	C	61300	Centro de Enseñanza para Extranjeros	S	2024-12-13	\N
398	OTR	C	61401	Centro Universitario de Estudios Cinematográficos	S	2024-12-13	\N
399	OTR	O	62101	Dirección General de Artes Visuales	S	2024-12-13	\N
400	OTR	O	64100	Dirección General de Divulgación de la Ciencia	S	2024-12-13	\N
401	OTR	O	72300	Dirección General de Personal	S	2024-12-13	\N
402	OTR	O	75901	Coordinación de Planeación	S	2024-12-13	\N
403	OTR	O	76201	Defensoría de los Derechos Universitarios	S	2024-12-13	\N
404	CHH	O	21114	Programa Universitario de Estudios del Desarrollo	S	2024-12-13	\N
405	CHH	C	21115	Centro. de Inv. Multidis. sobre Chiapas y la frontera sur	S	2024-12-13	\N
406	CIC	O	31116	Coordinación de Plataformas Oceanográficas	S	2024-12-13	\N
407	CIC	I	33401	Instituto de Investigaciones en Ecosistemas y Sustentabilidad	S	2024-12-13	\N
408	CIC	I	33501	Instituto de Radioastronomía y Astrofísica	S	2024-12-13	\N
409	FAE	F	42601	Facultad de Música	S	2024-12-13	\N
410	OTR	O	51200	Unidad Coord. de Serv. Acad.	S	2024-12-13	\N
411	OTR	C	61501	Centro Universitario de Teatro	S	2024-12-13	\N
412	OTR	O	99900	Otra entidad de la UNAM	S	2024-12-13	\N
413	OTR	O	99901	Entidad no identificada	S	2024-12-13	\N
414	FAE	E	43701	Escuela Nacional de Lenguas, Lingüística y Traducción	S	2024-12-13	\N
416	CIC	C	31124	Centro de Ciencias de la Complejidad	S	2024-12-13	\N
417	CIC	C	31123	Laboratorio Internacional de Investigación Sobre el Genoma Humano	S	2024-12-13	\N
418	CIC	I	33601	Instituto de Ciencias Aplicadas y Tecnología	S	2024-12-13	\N
419	FAE	E	43801	Escuela Nacional de Ciencias de la Tierra	S	2024-12-13	\N
420	FAE	E	44801	Escuela Nacional de Estudios Superiores, Unidad Mérida, Yucatán	S	2024-12-13	\N
421	FAE	E	44901	Escuela Nacional de Estudios Superiores, Unidad Juriquilla, Quéretaro	S	2024-12-13	\N
422	FAE	E	43901	Escuela Nacional de Artes Cinematográficas	S	2024-12-13	\N
423	\N	O	99902	Programa Universitario de Bioética	S	2024-12-13	\N
424	CIC	I	33701	Instituto de Ciencias de la Atmósfera y Cambio Climático	S	2024-12-13	\N
425	FAE	F	42700	Facultad de Enfermería y Obstetricia	S	2024-12-13	\N
426	FAE	E	43101	Escuela Nacional de Ciencias Forenses	S	2024-12-13	\N
427	CIC	I	33801	Instituto de Geociencias en Juriquilla, Quéretaro	S	2024-12-13	\N
\.


--
-- Data for Name: entidad_destino; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entidad_destino (nombre, activo, created_at, updated_at) FROM stdin;
Aalto University	S	2026-02-27	\N
Academia Mexicana de la Lengua	S	2026-02-27	\N
Academia Nacional de Bellas Artes	S	2026-02-27	\N
Académie de Créteil	S	2026-02-27	\N
Academy of Media Arts Cologne	S	2026-02-27	\N
Aix-Marseille Université	S	2026-02-27	\N
American Museum of Natural History	S	2026-02-27	\N
American University	S	2026-02-27	\N
American University/Migration Policy Institute	S	2026-02-27	\N
Amsterdam University of Applied Sciences	S	2026-02-27	\N
Animal & Plant Health Agency (Weybridge)	S	2026-02-27	\N
Archivo General de Indias	S	2026-02-27	\N
Archivo General e Histórico del Estado de Tamaulipas	S	2026-02-27	\N
Aristotle University of Thessaloniki	S	2026-02-27	\N
Arizona State University	S	2026-02-27	\N
Arizona-Sonora Desert Museum	S	2026-02-27	\N
Arts et Métiers ParisTech	S	2026-02-27	\N
Asociación Cubana de Producción Animal	S	2026-02-27	\N
Auburn University	S	2026-02-27	\N
Bayerische Staatssammlung für Paläontologie und Geologie	S	2026-02-27	\N
Baylor University	S	2026-02-27	\N
Benemérita Universidad Autónoma de Puebla	S	2026-02-27	\N
Biblioteca Nacional de España	S	2026-02-27	\N
Biblioteca Real de Bruselas	S	2026-02-27	\N
Bineuro	S	2026-02-27	\N
Brandeis University	S	2026-02-27	\N
Brown University	S	2026-02-27	\N
California Institute of Technology	S	2026-02-27	\N
Cambridge University Hospitals	S	2026-02-27	\N
Canadian Museum of Nature	S	2026-02-27	\N
Capital University of Economics and Business	S	2026-02-27	\N
Casa de Velázquez	S	2026-02-27	\N
Centraalbureau voor Schimmelcultures	S	2026-02-27	\N
Central European University, Vienna	S	2026-02-27	\N
Centre d`études en sciences sociales du religieux	S	2026-02-27	\N
Centre d´ Études et de Recherches Internationales, SciencePo	S	2026-02-27	\N
Centre de Coopération Internationale en Recherche Agronomique pour	S	2026-02-27	\N
Centre de Recherches Sociologiques et Politiques de Paris (Cresppa)	S	2026-02-27	\N
Centre for Genomic Regulation	S	2026-02-27	\N
Centre Hospitalier Regional Universitaire de Lille 2	S	2026-02-27	\N
Centro Brasileiro de Pesquisas Físicas	S	2026-02-27	\N
Centro de Astrobiología, CSIC	S	2026-02-27	\N
Centro de Biología Molecular Severo Ochoa, CSIC	S	2026-02-27	\N
Centro de Ciencias Humanas y Sociales, CSIC	S	2026-02-27	\N
Centro de Ciencias Medioambientales, CSIC	S	2026-02-27	\N
Centro de Edafología y Biología Aplicada del Segura, CSIC	S	2026-02-27	\N
Centro de Estudios Regionales Andinos (Bartolomé de las Casas)	S	2026-02-27	\N
Centro de Investigación Científica y de Educación Superior de Ensenada, B.C.	S	2026-02-27	\N
Centro de Investigación Científica y Educación Superior de Ensenada (CICESE)	S	2026-02-27	\N
Centro de Investigación en Alimentación y Desarrollo, A.C.	S	2026-02-27	\N
Centro de Investigación en Ingeniería y Ciencias Aplicadas - UAEM	S	2026-02-27	\N
Centro de Investigación Y Desarrollo de Tecnología Digital (Tijuana B.C.)	S	2026-02-27	\N
Centro de Investigaciones Biológicas, CSIC	S	2026-02-27	\N
Centro de Investigaciones de la Economía Mundial	S	2026-02-27	\N
Centro de Investigaciones Energéticas Medioambientales y Tecnológ	S	2026-02-27	\N
Centro de Investigaciones Energéticas Medioambientales y Tecnológicas	S	2026-02-27	\N
Centro de Investigaciones y Estudios Superiores en Antropología Social (CIESAS)	S	2026-02-27	\N
Centro de Pesquisas do Cacau	S	2026-02-27	\N
Centro del Profersorado y de Recursos de Gijón	S	2026-02-27	\N
Centro Europeo para la Investigación Nuclear (CERN)	S	2026-02-27	\N
Centro Interdisciplinar de Investigação Marinha e Ambiental	S	2026-02-27	\N
Centro Interuniversitario de Desarrollo	S	2026-02-27	\N
Centro Latinoamericano de Demografía (CELADE)	S	2026-02-27	\N
Centro Nacional de Biotecnología, CSIC	S	2026-02-27	\N
Centro Nacional de Investigaciones Cardiovasculares Carlos III	S	2026-02-27	\N
Centro Nacional de Investigaciones Metalúrgicas (CENIM-CSIC)	S	2026-02-27	\N
Centro Ricerche Frascati, ENEA	S	2026-02-27	\N
Colegio de México (Centro de Estudios Sociológicos)	S	2026-02-27	\N
Colegio de Michoacán	S	2026-02-27	\N
Columbia University	S	2026-02-27	\N
Commonwealth Scientific and Industrial Research Organisation	S	2026-02-27	\N
Companhia Ambiental do Estado de Sao Paulo	S	2026-02-27	\N
Concordia University	S	2026-02-27	\N
Consejo Latinoamericano de Ciencias Sociales	S	2026-02-27	\N
Consejo Nacional de Investigaciones Científicas y Técnicas	S	2026-02-27	\N
Consejo Superior de Investigaciones Científicas	S	2026-02-27	\N
Copenhagen Business School	S	2026-02-27	\N
Cornell University	S	2026-02-27	\N
Czech Technical University in Prague	S	2026-02-27	\N
Chulalongkorn University	S	2026-02-27	\N
Dartmouth College	S	2026-02-27	\N
Delft University of Technology	S	2026-02-27	\N
DePaul University	S	2026-02-27	\N
Deutsches Historisches Museum	S	2026-02-27	\N
Deutsches Krebsforschungszentrum	S	2026-02-27	\N
Donostia International Physics Center	S	2026-02-27	\N
Duke University	S	2026-02-27	\N
Eberhard Karls Universität Tübingen	S	2026-02-27	\N
École des Hautes Études en Sciences Sociales	S	2026-02-27	\N
École Nationale Supérieure des Arts et Métiers	S	2026-02-27	\N
École Normale Supérieure	S	2026-02-27	\N
École Normale Supérieure de Paris	S	2026-02-27	\N
École Polytechnique (ParisTech)	S	2026-02-27	\N
École Pratique des Hautes Études	S	2026-02-27	\N
Eidgenössische Technische Hochschule Zürich	S	2026-02-27	\N
El Colegio de la Frontera Norte, A.C.	S	2026-02-27	\N
El Colegio de la Frontera Sur	S	2026-02-27	\N
Emory University	S	2026-02-27	\N
Eötvös Loránd University	S	2026-02-27	\N
Escola Superior de Música de Catalunya	S	2026-02-27	\N
Escuela de Estudios Hispano-Americanos, CSIC	S	2026-02-27	\N
Escuela Nacional de Antropología e Historia (ENAH)	S	2026-02-27	\N
Escuela Permanente de Extensión Universitaria, UNAM	S	2026-02-27	\N
Escuela Superior Politécnica del Litoral	S	2026-02-27	\N
Estación Agrícola Experimental en León, CSIC	S	2026-02-27	\N
Estación Biológica de Doñana, CSIC	S	2026-02-27	\N
Estación Experimental de Aula Dei - CSIC	S	2026-02-27	\N
Estación Experimental de Zonas Áridas	S	2026-02-27	\N
European Southern Observatory	S	2026-02-27	\N
Facultad Latinoamericana de Ciencias Sociales, Ecuador	S	2026-02-27	\N
Finnish Environment Institute, SYKE	S	2026-02-27	\N
Florida State University	S	2026-02-27	\N
Fondation maison des sciences de l´ homme	S	2026-02-27	\N
Forest Service-Pacific Northwest Research Station	S	2026-02-27	\N
Frankfurt Institute of Advanced Studies	S	2026-02-27	\N
Freie Universität Berlin	S	2026-02-27	\N
Friedrich-Alexander-Universität Erlangen-Nürnberg	S	2026-02-27	\N
Fundación de la Hemofilia	S	2026-02-27	\N
Fundación para el Fomento de la Investigación Sanitaria y Biomédica de la Comunitat Valenciana	S	2026-02-27	\N
G2R Laboratory-Université Henri Poincaré	S	2026-02-27	\N
Geological Institute of Hungary	S	2026-02-27	\N
George Mason University	S	2026-02-27	\N
Georgetown University	S	2026-02-27	\N
Goethe Universität	S	2026-02-27	\N
Harokopio University	S	2026-02-27	\N
Harvard Graduate School of Education	S	2026-02-27	\N
Harvard School of Public Health	S	2026-02-27	\N
Harvard University	S	2026-02-27	\N
Harvard-Smithsonian Center for Astrophysics	S	2026-02-27	\N
Helsinki University of Technology	S	2026-02-27	\N
Hochschule für Musik, Theater und Medien Hannover	S	2026-02-27	\N
Hospital Central de Asturias	S	2026-02-27	\N
Husson University	S	2026-02-27	\N
Ibero-Amerikanisches Institut	S	2026-02-27	\N
Imperial College London	S	2026-02-27	\N
INCT IN-TREE	S	2026-02-27	\N
Indian Institute of Astrophysics	S	2026-02-27	\N
Indiana University (Bloomington)	S	2026-02-27	\N
Institución Milá y Fontanals - CSIC	S	2026-02-27	\N
Institut d´Astrophysique de Paris	S	2026-02-27	\N
Institut de Ciències Fotòniques	S	2026-02-27	\N
Institut de Génomique Fonctionnelle	S	2026-02-27	\N
Institut de Recerca en Energia de Catalunya (IREC)	S	2026-02-27	\N
Institut de Recherche Pour Le Développement (IRD)	S	2026-02-27	\N
Institut de Recherche sur les Phénomènes Hors Équilibre	S	2026-02-27	\N
Institut de Recherches sur la Catalyse et l´environnement de Lyon	S	2026-02-27	\N
Institut des Amériques	S	2026-02-27	\N
Institut du Fer à Moulin	S	2026-02-27	\N
Institut Méditerranéen d´Oceanologie	S	2026-02-27	\N
Institut Mediterrani d´Estudis Avancats, CSIC	S	2026-02-27	\N
Institut National de la Recherche Agronomique	S	2026-02-27	\N
Institut National des Sciences Appliquées de Toulouse	S	2026-02-27	\N
Institut Royal des Sciences Naturelles de Belgique	S	2026-02-27	\N
Institute for Advanced Study	S	2026-02-27	\N
Institute for Applied Mathematics Russian Academy of Science	S	2026-02-27	\N
Institute of Technology Tralee	S	2026-02-27	\N
Instituto Andaluz de Ciencias de la Tierra	S	2026-02-27	\N
Instituto Cajal, CSIC	S	2026-02-27	\N
Instituto de Agrobiotecnología, CSIC	S	2026-02-27	\N
Instituto de América Latina de la Academia China de Ciencias Sociales	S	2026-02-27	\N
Instituto de Análisis Económico, CSIC	S	2026-02-27	\N
Instituto de Astrofísica de Andalucia, CSIC	S	2026-02-27	\N
Instituto de Astrofísica de Canarias	S	2026-02-27	\N
Instituto de Biomedicina de Valencia (IBV-CSIC)	S	2026-02-27	\N
Instituto de Cibernética, Matemática y Física	S	2026-02-27	\N
Instituto de Ciencia de Materiales de Barcelona, CSIC	S	2026-02-27	\N
Instituto de Ciencia de Materiales de Madrid, CSIC	S	2026-02-27	\N
Instituto de Ciencia de Materiales de Sevilla, CSIC	S	2026-02-27	\N
Instituto de Ciencias de la Tierra Jaume Almera	S	2026-02-27	\N
Instituto de Ciencias del Espacio, CSIC	S	2026-02-27	\N
Instituto de Ciencias del Mar, CSIC	S	2026-02-27	\N
Instituto de Ciencias Humanas, Sociales y Ambientales	S	2026-02-27	\N
Instituto de Desarrollo Económico y Social	S	2026-02-27	\N
Instituto de Diagnóstico Ambiental y Estudios del Agua, CSIC	S	2026-02-27	\N
Instituto de Economía y Geografía, CSIC	S	2026-02-27	\N
Instituto de Estructura de la Materia, CSIC	S	2026-02-27	\N
Instituto de Física Aplicada, CSIC	S	2026-02-27	\N
Instituto de Física Corpuscular, CSIC	S	2026-02-27	\N
Instituto de Geociencias, CSIC	S	2026-02-27	\N
Instituto de Historia de Cuba	S	2026-02-27	\N
Instituto de Historia, CSIC	S	2026-02-27	\N
Instituto de Investigaciones Biomédicas de Barcelona, CSIC	S	2026-02-27	\N
Instituto de Investigaciones en Fruticultura Tropical	S	2026-02-27	\N
Instituto de Investigaciones para la Industria Alimenticia	S	2026-02-27	\N
Instituto de Neurobiología Ramón Cajal - CSIC	S	2026-02-27	\N
Instituto de Neurociencias de Alicante - CSIC	S	2026-02-27	\N
Instituto de Neurociencias, CSIC	S	2026-02-27	\N
Instituto de Óptica Daza de Valdés - CSIC	S	2026-02-27	\N
Instituto de Química Física Rocasolano, CSIC	S	2026-02-27	\N
Instituto de Recursos Naturales y Agrobiología de Salamanca	S	2026-02-27	\N
Instituto de Tecnologías Físicas y de la Información Leonardo Torres Quevedo - CSIC	S	2026-02-27	\N
Instituto de Vulcanología y Sismología, Academia de Ciencias de Rusia	S	2026-02-27	\N
Instituto Español de Oceanografía	S	2026-02-27	\N
Instituto Geotécnico de Noruega	S	2026-02-27	\N
Instituto Mexicano de Tecnología del Agua	S	2026-02-27	\N
Instituto Mexicano del Petróleo (IMP)	S	2026-02-27	\N
Instituto Nacional de Astrofísica, Óptica y Electrónica (INAOE)	S	2026-02-27	\N
Instituto Nacional de Electricidad y Energías Limpias	S	2026-02-27	\N
Instituto Nacional de Enfermedades Respiratorias (INER)	S	2026-02-27	\N
Instituto Nacional de Investigación y Tecnología Agraria y Alimentaria	S	2026-02-27	\N
Instituto Nacional de Investigaciones Nucleares (ININ)	S	2026-02-27	\N
Instituto Nacional de Pediatría (INP)	S	2026-02-27	\N
Instituto Nacional de Psiquiatría Ramón de la Fuente Muñiz	S	2026-02-27	\N
Instituto Nacional de Salud Pública	S	2026-02-27	\N
Instituto Nacional de Tecnología Agropecuaria	S	2026-02-27	\N
Instituto Nacional de Tecnología Agropecuaria (Corrientes)	S	2026-02-27	\N
Instituto Politécnico Nacional (CICATA)	S	2026-02-27	\N
Instituto Politécnico Nacional (CINVESTAV)	S	2026-02-27	\N
Instituto Politécnico Nacional (ESFM)	S	2026-02-27	\N
Instituto Politécnico Nacional (ESIME)	S	2026-02-27	\N
Instituto Politécnico Nacional (IPN)	S	2026-02-27	\N
Instituto Superior de Ciencias do Trabalho e da Empresa	S	2026-02-27	\N
Instituto Superior Técnico, Lisboa	S	2026-02-27	\N
Instituto Tecnológico de la Costa Grande	S	2026-02-27	\N
Instituto Universitario Ortega y Gasset	S	2026-02-27	\N
International Agency for Research on Cancer	S	2026-02-27	\N
Iowa State University	S	2026-02-27	\N
Istituto di Ricovero e Cura a Carattere Scientifico San Raffaele Pisana	S	2026-02-27	\N
Istituto di Scienze dell´ Atmosfera e del Clima - CNR	S	2026-02-27	\N
Istituto Italiano di Tecnologia	S	2026-02-27	\N
Istituto Nazionale di Fisica Nucleare, Sezione di Ferrara	S	2026-02-27	\N
Istituto per lo Studio degli Ecosistemi, CNR	S	2026-02-27	\N
Istituto Superiore di Sanità	S	2026-02-27	\N
Istituto Universitario di Studi Superiori di Pavia	S	2026-02-27	\N
Jawaharlal Nehru University	S	2026-02-27	\N
Johannes Gutenberg-Universität Mainz	S	2026-02-27	\N
Justus-Liebig-Universität Giessen	S	2026-02-27	\N
Kansas State Univeristy	S	2026-02-27	\N
Karlsruher Institut für Technologie	S	2026-02-27	\N
Katholieke Universiteit Leuven	S	2026-02-27	\N
Kennesaw State University	S	2026-02-27	\N
Kobe University	S	2026-02-27	\N
Korean Institute of Geoscience and Mineral Resources	S	2026-02-27	\N
Kyoto University	S	2026-02-27	\N
Laboratoire d´Océanographie de Villefranche, CNRS-Sorbonne Univer	S	2026-02-27	\N
Laboratoire de Génie Électrique et Électronique de Paris	S	2026-02-27	\N
Lancaster University	S	2026-02-27	\N
Leibniz Institute for Zoo and Wildlife	S	2026-02-27	\N
Leibniz-Institut für Astrophysik Potsdam	S	2026-02-27	\N
Leibniz-Institut Für Umwelt-Medizinische Forschung	S	2026-02-27	\N
Leibniz-Institut Für ZOO-Und Wildtierforschung	S	2026-02-27	\N
Lewis & Clark College	S	2026-02-27	\N
Libera Universitá di Lingue e Comunicazione	S	2026-02-27	\N
Linköping University	S	2026-02-27	\N
London School of Economics & Political Science	S	2026-02-27	\N
Loughborough University	S	2026-02-27	\N
Louisiana State University	S	2026-02-27	\N
Loyola University Chicago	S	2026-02-27	\N
Ludwig-Maximilians-Universität München	S	2026-02-27	\N
Lunds Universitet	S	2026-02-27	\N
Macquarie University	S	2026-02-27	\N
Marine Biological Laboratory	S	2026-02-27	\N
Massachusetts Institute of Technology	S	2026-02-27	\N
Massey University	S	2026-02-27	\N
Max - Planck - Institut für ausländisches und internationales Strafrecht	S	2026-02-27	\N
Max - Planck - Institut für Gravitationsphysik	S	2026-02-27	\N
Max - Planck - Institut für Molekulare Genetik	S	2026-02-27	\N
Max - Planck - Institut für Radioastronomie	S	2026-02-27	\N
Max Planck Institute for Psycholinguistics	S	2026-02-27	\N
McGill University	S	2026-02-27	\N
McMaster University	S	2026-02-27	\N
Michigan State University	S	2026-02-27	\N
Missouri University of Science and Technology	S	2026-02-27	\N
Musée de l´Homme	S	2026-02-27	\N
Museo Nacional Centro de Arte Reina Sofía	S	2026-02-27	\N
Museo Nacional de Arte de Cataluña	S	2026-02-27	\N
Museo Nacional de Ciencias Naturales	S	2026-02-27	\N
Museu de Arte do Rio	S	2026-02-27	\N
Muséum National d Histoire Naturelle	S	2026-02-27	\N
Museum Volkenkunde	S	2026-02-27	\N
Nanzan University	S	2026-02-27	\N
National Center for Toxicological Research	S	2026-02-27	\N
National Institute of Mental Health	S	2026-02-27	\N
National Institute of Oncology	S	2026-02-27	\N
National Institute on Drug Abuse	S	2026-02-27	\N
National Institutes of Health	S	2026-02-27	\N
National Renewable Energy Laboratory	S	2026-02-27	\N
National Taiwan University	S	2026-02-27	\N
New México State University	S	2026-02-27	\N
New York University	S	2026-02-27	\N
Newcastle University	S	2026-02-27	\N
North Carolina Central University	S	2026-02-27	\N
Northearstern University	S	2026-02-27	\N
Northern Arizona University	S	2026-02-27	\N
Northwestern University	S	2026-02-27	\N
Oak Ridge National Laboratory	S	2026-02-27	\N
Oakland University	S	2026-02-27	\N
Observatoire de la Cote d`Azur	S	2026-02-27	\N
Observatoire de Paris Meudon	S	2026-02-27	\N
Ohio State University	S	2026-02-27	\N
Ohio University	S	2026-02-27	\N
Oregon State University	S	2026-02-27	\N
Organización Mundial de Sanidad Animal (OIE)	S	2026-02-27	\N
Oxford Brookes University	S	2026-02-27	\N
Oxford University	S	2026-02-27	\N
Panteion University	S	2026-02-27	\N
Peabody Museum of Archaeology & Ethnology	S	2026-02-27	\N
Pennsylvania State University	S	2026-02-27	\N
Philipps-Universität Marburg	S	2026-02-27	\N
Physical Research Laboratory, Ahmedabab	S	2026-02-27	\N
Pontificia Universidad Católica de Chile	S	2026-02-27	\N
Pontifícia Universidade Católica de Rio Grande do Sul	S	2026-02-27	\N
Prefectural University of Hiroshima	S	2026-02-27	\N
Princeton University	S	2026-02-27	\N
Purdue University	S	2026-02-27	\N
Queen´s University Belfast	S	2026-02-27	\N
Radboud University Nijmegen	S	2026-02-27	\N
Real Academia de Bellas Artes de San Fernando	S	2026-02-27	\N
Rheinisch-Westfälische Technische Hochschule Aachen	S	2026-02-27	\N
Rhodes College	S	2026-02-27	\N
Rice University	S	2026-02-27	\N
Rothamsted Research	S	2026-02-27	\N
Royal Botanic Gardens Edinburgh	S	2026-02-27	\N
Royal Ontario Museum	S	2026-02-27	\N
Ruhr Universität Bochum	S	2026-02-27	\N
Russian Academy of Sciences	S	2026-02-27	\N
Rutgers University	S	2026-02-27	\N
Rutgers, The State University of New Jersey	S	2026-02-27	\N
RWTH Aachen University	S	2026-02-27	\N
Saint-Petersburg State Polytechnical University	S	2026-02-27	\N
Scottish Agricultural College	S	2026-02-27	\N
Scuola Superiore Sant Anna	S	2026-02-27	\N
Secretaría de Salud	S	2026-02-27	\N
Simon Fraser University	S	2026-02-27	\N
Sistema Económico Latinoamericano y del Caribe	S	2026-02-27	\N
Smithsonian Institution	S	2026-02-27	\N
Sociedad Argentina de Análisis Filosófico	S	2026-02-27	\N
Southern Cross University	S	2026-02-27	\N
Southern Methodist University	S	2026-02-27	\N
Stanford University	S	2026-02-27	\N
Stanford University School of Medicine	S	2026-02-27	\N
State University of New York (Stony Brook)	S	2026-02-27	\N
State University of San Diego	S	2026-02-27	\N
Steklov Institute of Mathematics of Russian Academy of Sciences	S	2026-02-27	\N
Stellenbosch University	S	2026-02-27	\N
Swedish University of Agricultural Sciences	S	2026-02-27	\N
Syracuse University	S	2026-02-27	\N
Taras Shevchenko National University of Kyiv	S	2026-02-27	\N
Technical University of Denmark	S	2026-02-27	\N
Technische Universität Graz	S	2026-02-27	\N
Technische Universität Wien	S	2026-02-27	\N
Tel Aviv University	S	2026-02-27	\N
Temple University	S	2026-02-27	\N
Texas A & M University	S	2026-02-27	\N
Texas State Historical Association	S	2026-02-27	\N
Texas State University	S	2026-02-27	\N
Texas State University at San Marcos	S	2026-02-27	\N
Texas Tech University	S	2026-02-27	\N
The Hospital for Sick Children, Research Institute	S	2026-02-27	\N
The Institute for Molecular Medicine	S	2026-02-27	\N
The Levy Economics Institute of Bard College	S	2026-02-27	\N
The New School for Social Research	S	2026-02-27	\N
The University of Arizona	S	2026-02-27	\N
The University of Auckland	S	2026-02-27	\N
The University of British Columbia	S	2026-02-27	\N
The University of Chicago	S	2026-02-27	\N
The University of Edimburgh	S	2026-02-27	\N
The University of Georgia	S	2026-02-27	\N
The University of Melbourne	S	2026-02-27	\N
The University of New México	S	2026-02-27	\N
The University of Nottingham	S	2026-02-27	\N
The University of Sheffield	S	2026-02-27	\N
The University of Sydney	S	2026-02-27	\N
The University of Texas (Arlington)	S	2026-02-27	\N
The University of Texas (Dallas)	S	2026-02-27	\N
The University of Texas At Austin	S	2026-02-27	\N
The University of Texas at San Antonio	S	2026-02-27	\N
The University of Texas Medical Branch at Galveston	S	2026-02-27	\N
The University of Toledo	S	2026-02-27	\N
The University of Vermont	S	2026-02-27	\N
Thomas Jefferson University	S	2026-02-27	\N
Tierärztlichen Hochschule Hannover	S	2026-02-27	\N
Torrey Pines Institute for Molecular Studies	S	2026-02-27	\N
Tsinghua University	S	2026-02-27	\N
U.S. Geological Survey	S	2026-02-27	\N
United States Department of Agriculture	S	2026-02-27	\N
Universidad Arcis	S	2026-02-27	\N
Universidad Autónoma de Aguascalientes	S	2026-02-27	\N
Universidad Autónoma de Baja California	S	2026-02-27	\N
Universidad Autónoma de Barcelona	S	2026-02-27	\N
Universidad Autónoma de Ciudad Juárez	S	2026-02-27	\N
Universidad Autónoma de Chapingo	S	2026-02-27	\N
Universidad Autónoma de Chiapas	S	2026-02-27	\N
Universidad Autónoma de Guerrero	S	2026-02-27	\N
Universidad Autónoma de la Ciudad de México	S	2026-02-27	\N
Universidad Autónoma de Madrid	S	2026-02-27	\N
Universidad Autónoma de Nuevo León	S	2026-02-27	\N
Universidad Autónoma de Querétaro	S	2026-02-27	\N
Universidad Autónoma de Yucatán	S	2026-02-27	\N
Universidad Autónoma del Estado de Hidalgo	S	2026-02-27	\N
Universidad Autónoma del Estado de México	S	2026-02-27	\N
Universidad Autónoma del Estado de Morelos	S	2026-02-27	\N
Universidad Autónoma Metropolitana (UAM Iztapalapa)	S	2026-02-27	\N
Universidad Autónoma Metropolitana (UAM Xochimilco)	S	2026-02-27	\N
Universidad Autónoma Metropolitana (UAM)	S	2026-02-27	\N
Universidad Carlos III de Madrid	S	2026-02-27	\N
Universidad Católica Andrés Bello	S	2026-02-27	\N
Universidad Católica de Córdoba	S	2026-02-27	\N
Universidad Complutense de Madrid	S	2026-02-27	\N
Universidad Checa de Ciencias de la Vida en Praga	S	2026-02-27	\N
Universidad de Alberta	S	2026-02-27	\N
Universidad de Alcalá	S	2026-02-27	\N
Universidad de Alicante	S	2026-02-27	\N
Universidad de Almería	S	2026-02-27	\N
Universidad de Antioquia	S	2026-02-27	\N
Universidad de Barcelona	S	2026-02-27	\N
Universidad de Buenos Aires	S	2026-02-27	\N
Universidad de Burgos	S	2026-02-27	\N
Universidad de Cádiz	S	2026-02-27	\N
Universidad de California (Berkeley)	S	2026-02-27	\N
Universidad de California (Davis)	S	2026-02-27	\N
Universidad de California (Riverside)	S	2026-02-27	\N
Universidad de California (San Diego)	S	2026-02-27	\N
Universidad de California (Santa Cruz)	S	2026-02-27	\N
Universidad de Cambridge	S	2026-02-27	\N
Universidad de Cantabria	S	2026-02-27	\N
Universidad de Castilla La Mancha	S	2026-02-27	\N
Universidad de Ciencias Empresariales y Sociales	S	2026-02-27	\N
Universidad de Colima	S	2026-02-27	\N
Universidad de Concepción	S	2026-02-27	\N
Universidad de Córdoba	S	2026-02-27	\N
Universidad de Costa Rica	S	2026-02-27	\N
Universidad de Chile	S	2026-02-27	\N
Universidad de Deusto	S	2026-02-27	\N
Universidad de Extremadura	S	2026-02-27	\N
Universidad de Granada	S	2026-02-27	\N
Universidad de Guadalajara	S	2026-02-27	\N
Universidad de Guanajuato	S	2026-02-27	\N
Universidad de Huelva	S	2026-02-27	\N
Universidad de Indonesia	S	2026-02-27	\N
Universidad de Jaén	S	2026-02-27	\N
Universidad de la Habana	S	2026-02-27	\N
Universidad de la Laguna	S	2026-02-27	\N
Universidad de la República de Uruguay	S	2026-02-27	\N
Universidad de Lanus	S	2026-02-27	\N
Universidad de Las Palmas de Gran Canaria	S	2026-02-27	\N
Universidad de León	S	2026-02-27	\N
Universidad de Londres	S	2026-02-27	\N
Universidad de los Lagos	S	2026-02-27	\N
Universidad de Málaga	S	2026-02-27	\N
Universidad de Maryland (College Park)	S	2026-02-27	\N
Universidad de Murcia	S	2026-02-27	\N
Universidad de Navarra	S	2026-02-27	\N
Universidad de Oviedo	S	2026-02-27	\N
Universidad de Palermo	S	2026-02-27	\N
Universidad de París VI (Pierre y Marie Curie)	S	2026-02-27	\N
Universidad de Puerto Rico en Cayey	S	2026-02-27	\N
Universidad de Quintana Roo	S	2026-02-27	\N
Universidad de Salamanca	S	2026-02-27	\N
Universidad de San Carlos de Guatemala	S	2026-02-27	\N
Universidad de Santiago de Chile	S	2026-02-27	\N
Universidad de Sevilla	S	2026-02-27	\N
Universidad de Sonora	S	2026-02-27	\N
Universidad de Tartu	S	2026-02-27	\N
Universidad de Texas	S	2026-02-27	\N
Universidad de Valencia	S	2026-02-27	\N
Universidad de Valparaíso	S	2026-02-27	\N
Universidad de Valladolid	S	2026-02-27	\N
Universidad de Witwatersrand	S	2026-02-27	\N
Universidad de Zaragoza	S	2026-02-27	\N
Universidad del Caribe	S	2026-02-27	\N
Universidad del Cauca	S	2026-02-27	\N
Universidad del País Vasco	S	2026-02-27	\N
Universidad del Valle	S	2026-02-27	\N
Universidad del Zulia	S	2026-02-27	\N
Universidad Estatal de Moscú	S	2026-02-27	\N
Universidad Estatal de Moscú Lomonosov	S	2026-02-27	\N
Universidad Industrial de Santander	S	2026-02-27	\N
Universidad Jaime I	S	2026-02-27	\N
Universidad Libre de Berlín	S	2026-02-27	\N
Universidad Michoacana de San Nicolás de Hidalgo	S	2026-02-27	\N
Universidad Nacional - Costa Rica	S	2026-02-27	\N
Universidad Nacional Autónoma de México	S	2026-02-27	\N
Universidad Nacional de Avellaneda	S	2026-02-27	\N
Universidad Nacional de Colombia	S	2026-02-27	\N
Universidad Nacional de Córdoba	S	2026-02-27	\N
Universidad Nacional de Educación a Distancia	S	2026-02-27	\N
Universidad Nacional de La Plata	S	2026-02-27	\N
Universidad Nacional de Lomas de Zamora	S	2026-02-27	\N
Universidad Nacional de Quilmes	S	2026-02-27	\N
Universidad Nacional de San Martín	S	2026-02-27	\N
Universidad Nacional Mayor de San Marcos	S	2026-02-27	\N
Universidad Nacional Técnica de Ucrania	S	2026-02-27	\N
Universidad Pablo de Olavide	S	2026-02-27	\N
Universidad Politécnica de Cartagena	S	2026-02-27	\N
Universidad Politécnica de Catalunya	S	2026-02-27	\N
Universidad Politécnica de Madrid	S	2026-02-27	\N
Universidad Politécnica de Valencia	S	2026-02-27	\N
Universidad Pompeu Fabra	S	2026-02-27	\N
Universidad Pública de Navarra	S	2026-02-27	\N
Universidad Rafael Landívar	S	2026-02-27	\N
Universidad Rey Juan Carlos	S	2026-02-27	\N
Universidad San Francisco de Quito	S	2026-02-27	\N
Universidad Técnica Checa de Praga	S	2026-02-27	\N
Universidad Técnica de Braunschweig	S	2026-02-27	\N
Universidad Veracruzana	S	2026-02-27	\N
Universidade Aveiro	S	2026-02-27	\N
Universidade da Coruña	S	2026-02-27	\N
Universidade de Évora	S	2026-02-27	\N
Universidade de Lisboa	S	2026-02-27	\N
Universidade de Santiago de Compostela	S	2026-02-27	\N
Universidade de Sao Paulo	S	2026-02-27	\N
Universidade de Vigo	S	2026-02-27	\N
Universidade Estadual da Paraíba	S	2026-02-27	\N
Universidade Estadual de Campinas (UNICAMP)	S	2026-02-27	\N
Universidade Estadual de Maringá	S	2026-02-27	\N
Universidade Federal da Bahia	S	2026-02-27	\N
Universidade Federal de Lavras	S	2026-02-27	\N
Universidade Federal de Pernambuco	S	2026-02-27	\N
Universidade Federal de Santa Catarina	S	2026-02-27	\N
Universidade Federal de Sao Carlos	S	2026-02-27	\N
Universidade Federal do Ceara	S	2026-02-27	\N
Universidade Federal do Paraná	S	2026-02-27	\N
Universidade Federal do Rio de Janeiro	S	2026-02-27	\N
Universidade Federal do Rio Grande do Sul	S	2026-02-27	\N
Universidade Federal Fluminense	S	2026-02-27	\N
Universidade Lusófona	S	2026-02-27	\N
Universidade Lusófona de Humanidades e Tecnologias	S	2026-02-27	\N
Universidade Presbiteriana Mackenzie	S	2026-02-27	\N
Università Degli Studi di Bari Aldo Moro	S	2026-02-27	\N
Università Degli Studi di Genova	S	2026-02-27	\N
Università Degli Studi di Napoli Federico II	S	2026-02-27	\N
Università Degli Studi di Padova	S	2026-02-27	\N
Università Degli Studi di Pavia	S	2026-02-27	\N
Università Degli Studi di Roma (La Sapienza)	S	2026-02-27	\N
Università degli Studi di Roma (Tor Vergata)	S	2026-02-27	\N
Università Degli Studi di Torino	S	2026-02-27	\N
Università Degli Studi Firenze	S	2026-02-27	\N
Università Degli Studi Roma Tre	S	2026-02-27	\N
Università della Calabria	S	2026-02-27	\N
Università di Bologna	S	2026-02-27	\N
Università di Roma (La Sapienza)	S	2026-02-27	\N
Universitat Autònoma de Barcelona	S	2026-02-27	\N
Universität Bern	S	2026-02-27	\N
Universität Bonn	S	2026-02-27	\N
Universitat de Barcelona	S	2026-02-27	\N
Universitat de Girona	S	2026-02-27	\N
Universitat de les Illes Balears	S	2026-02-27	\N
Universitat de València	S	2026-02-27	\N
Universität des Saarlandes	S	2026-02-27	\N
Universität Heidelberg	S	2026-02-27	\N
Universitat Jaume I	S	2026-02-27	\N
Universität Leipzig	S	2026-02-27	\N
Universitat Politècnica de Catalunya	S	2026-02-27	\N
Universitat Politècnica de València	S	2026-02-27	\N
Universitat Pompeu Fabra	S	2026-02-27	\N
Universität Potsdam	S	2026-02-27	\N
Universität Stuttgart	S	2026-02-27	\N
Universität Wien	S	2026-02-27	\N
Universität Würzburg	S	2026-02-27	\N
Universität zu Kiel	S	2026-02-27	\N
Universität zu Köln	S	2026-02-27	\N
Universität zu Lübeck	S	2026-02-27	\N
Universität Zürich	S	2026-02-27	\N
Université Aix-Marseille I	S	2026-02-27	\N
Université Clermont Auvergne	S	2026-02-27	\N
Université d´Angers	S	2026-02-27	\N
Université de Bordeaux	S	2026-02-27	\N
Université de Caen	S	2026-02-27	\N
Université de la Rochelle	S	2026-02-27	\N
Université de Lorraine	S	2026-02-27	\N
Université de Lyon III	S	2026-02-27	\N
Université de Mons	S	2026-02-27	\N
Université de Montréal	S	2026-02-27	\N
Université de Nantes	S	2026-02-27	\N
Université de Paris I (Panthéon-Sorbonne)	S	2026-02-27	\N
Université de Paris IV (Paris-Sorbonne)	S	2026-02-27	\N
Université de Paris V (Rene Descartes)	S	2026-02-27	\N
Université de Paris VI (Pierre Et Marie Curie)	S	2026-02-27	\N
Université de Paris VIII (Paris-Vincennes)	S	2026-02-27	\N
Université de Paris X (Paris-Nanterre)	S	2026-02-27	\N
Université de Paris XI (Paris-Sud)	S	2026-02-27	\N
Université de Paris XII (Paris-Val-De Marne)	S	2026-02-27	\N
Université de Paris XIII (Paris-Nord)	S	2026-02-27	\N
Université de Paris-Nanterre	S	2026-02-27	\N
Université de Perpignan	S	2026-02-27	\N
Université de Toulouse Le Mirail	S	2026-02-27	\N
Université des Sciences et Technologies de Lille	S	2026-02-27	\N
Université du Québec à Montréal	S	2026-02-27	\N
Université du Québec en Outaouais	S	2026-02-27	\N
Université Gustave Eiffel	S	2026-02-27	\N
Université Jean Moulin, Lyon 3	S	2026-02-27	\N
Université Joseph Fourier	S	2026-02-27	\N
Université Laval	S	2026-02-27	\N
Universite Libre de Bruxelles	S	2026-02-27	\N
Université Lumière Lyon 2	S	2026-02-27	\N
Université Nice Sophia Antipolis	S	2026-02-27	\N
Université Paris 13	S	2026-02-27	\N
Université Paris Diderot	S	2026-02-27	\N
Université Paris Diderot (Paris 7)	S	2026-02-27	\N
Université Paris Ouest Nanterre La Défense	S	2026-02-27	\N
Université Paul Sabatier	S	2026-02-27	\N
Université Pierre et Marie Curie - Paris 6	S	2026-02-27	\N
Université Saint-Louis - Bruxelles	S	2026-02-27	\N
Université Sorbonne-Nouvelle (Paris 3)	S	2026-02-27	\N
Université Stendhal (Grenoble 3)	S	2026-02-27	\N
Universiteit Leiden	S	2026-02-27	\N
Universiteit Maastricht	S	2026-02-27	\N
Universiteit Utrecht	S	2026-02-27	\N
University at Buffalo, SUNY	S	2026-02-27	\N
University College Cork	S	2026-02-27	\N
University College Dublin	S	2026-02-27	\N
University College London	S	2026-02-27	\N
University of Adelaide	S	2026-02-27	\N
University of Alberta	S	2026-02-27	\N
University of Arkansas	S	2026-02-27	\N
University of Bath	S	2026-02-27	\N
University of Birmingham	S	2026-02-27	\N
University of Bristol	S	2026-02-27	\N
University of California	S	2026-02-27	\N
University of California (Berkeley)	S	2026-02-27	\N
University of California (Davis)	S	2026-02-27	\N
University of California (Irvine)	S	2026-02-27	\N
University of California (Los Ángeles)	S	2026-02-27	\N
University of California (Riverside)	S	2026-02-27	\N
University of California (San Diego)	S	2026-02-27	\N
University of California (San Francisco)	S	2026-02-27	\N
University of California (Santa Barbara)	S	2026-02-27	\N
University of California (Santa Cruz)	S	2026-02-27	\N
University of Cambridge	S	2026-02-27	\N
University of Central Lancashire	S	2026-02-27	\N
University of Cincinnati	S	2026-02-27	\N
University of Colorado (Boulder)	S	2026-02-27	\N
University of Connecticut	S	2026-02-27	\N
University of Copenhagen	S	2026-02-27	\N
University of Dundee	S	2026-02-27	\N
University of Durham	S	2026-02-27	\N
University of East Anglia	S	2026-02-27	\N
University of Florida	S	2026-02-27	\N
University of Glasgow	S	2026-02-27	\N
University of Gothenburg	S	2026-02-27	\N
University of Guelph	S	2026-02-27	\N
University of Hawai´i	S	2026-02-27	\N
University of Hawaii At Manoa	S	2026-02-27	\N
University of Helsinki	S	2026-02-27	\N
University of Iceland	S	2026-02-27	\N
University of Idaho	S	2026-02-27	\N
University of Kent	S	2026-02-27	\N
University of Leeds	S	2026-02-27	\N
University of Leicester	S	2026-02-27	\N
University of Lincoln	S	2026-02-27	\N
University of Ljubljana	S	2026-02-27	\N
University of London	S	2026-02-27	\N
University of Madras	S	2026-02-27	\N
University of Manchester	S	2026-02-27	\N
University of Maryland	S	2026-02-27	\N
University of Maryland (College Park)	S	2026-02-27	\N
University of Massachusetts (Amherst)	S	2026-02-27	\N
University of Massachusetts (Worcester)	S	2026-02-27	\N
University of Miami	S	2026-02-27	\N
University of Michigan (Ann Arbor)	S	2026-02-27	\N
University of Minnesota	S	2026-02-27	\N
University of Missouri (Columbia)	S	2026-02-27	\N
University of Missouri (Kansas City)	S	2026-02-27	\N
University of Nevada-Reno	S	2026-02-27	\N
University of New Hampshire	S	2026-02-27	\N
University of Notre Dame	S	2026-02-27	\N
University of Otago	S	2026-02-27	\N
University of Ottawa	S	2026-02-27	\N
University of Oxford	S	2026-02-27	\N
University of Pennsylvania	S	2026-02-27	\N
University of Pittsburgh	S	2026-02-27	\N
University of Plymouth	S	2026-02-27	\N
University of Prince Edward Island	S	2026-02-27	\N
University of Pune	S	2026-02-27	\N
University of Southampton	S	2026-02-27	\N
University of Southern California	S	2026-02-27	\N
University of St Andrews	S	2026-02-27	\N
University of Sussex	S	2026-02-27	\N
University of Szeged	S	2026-02-27	\N
University of Technology and Life Sciences in Bydgoszcz	S	2026-02-27	\N
University of Toronto	S	2026-02-27	\N
University of Toronto (Scarborough)	S	2026-02-27	\N
University of Twente	S	2026-02-27	\N
University of Victoria	S	2026-02-27	\N
University of Washington	S	2026-02-27	\N
University of Washington (Bothell)	S	2026-02-27	\N
University of Washington (Seattle)	S	2026-02-27	\N
University of Waterloo	S	2026-02-27	\N
University of Wisconsin	S	2026-02-27	\N
University of Wisconsin (Madison)	S	2026-02-27	\N
University of Wyoming	S	2026-02-27	\N
Victoria University of Wellington	S	2026-02-27	\N
Vrije Universiteit Amsterdam	S	2026-02-27	\N
Vrije Universiteit Brussel	S	2026-02-27	\N
Waseda University	S	2026-02-27	\N
Washington State Department of Natural Resources	S	2026-02-27	\N
Weizmann Institute of Science	S	2026-02-27	\N
Western University	S	2026-02-27	\N
Wilfrid Laurier University	S	2026-02-27	\N
Wuhan University of Technology	S	2026-02-27	\N
Yale University	S	2026-02-27	\N
Yerevan Physics Institute	S	2026-02-27	\N
York University	S	2026-02-27	\N
Zentrum für Allgemeine Sprachwissenschaft	S	2026-02-27	\N
Zoologische Staatssammlung München	S	2026-02-27	\N
\.

--
-- Data for Name: entidad_solicita; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entidad_solicita (id_entidad_solicita, nombre, activo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: especialidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.especialidad (nombre, activo, created_at, updated_at) FROM stdin;
Perspectiva de Género,Investigación Básica	S	2024-12-13	\N
Investigación Básica	S	2024-12-13	\N
Investigación Básica,Perspectiva de Género	S	2024-12-13	\N
Investigación Básica,Temática de Jóvenes	S	2024-12-13	\N
Investigación Básica,Perspectiva de Género,Temática de Jóvenes	S	2024-12-13	\N
Perspectiva de Género	S	2024-12-13	\N
Temática de Jóvenes	S	2024-12-13	\N
Temática de Jóvenes,Perspectiva de Género	S	2024-12-13	\N
Investigación Básica,Temática de Jóvenes,Perspectiva de Género	S	2024-12-13	\N
\.


--
-- Data for Name: estado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado (id_estado, nombre, activo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: estado_tarea_carga; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_tarea_carga (id_estado_carga, descripcion) FROM stdin;
1	Archivo recibido
3	Archivo leido
4	Validando datos de libro
5	Datos del libro validados
6	Cargando datos a la base de datos
7	Datos cargados a la base de datos
2	Leyendo archivo
8	Error
\.


--
-- Data for Name: estimulo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estimulo (id_estimulo, id_estimulo_otorgado, id_persona, id_pais, id_entidad_destino, id_convocatoria_estimulos, dependencia, id_gran_area, id_area, numero_horas_semana, fecha_desde, fecha_hasta, entidad_destino, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: estimulo_otorgado; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estimulo_otorgado (id_estimulo_otorgado, id_tipo_estimulo, codigo_estimulo_otorgado, nombre, activo, created_at, updated_at) FROM stdin;
1	1	1	ABEL VICENCIO TOVAR	S	2025-02-25	\N
2	1	3	ALEXANDER I. OPARIN	S	2025-02-25	\N
3	1	2	ALBERTO GUEVARA ROJAS	S	2025-02-25	\N
4	1	4	ALFONSO NORIEGA CANTU	S	2025-02-25	\N
5	1	7	ANGEL MA. GARIBAY K.	S	2025-02-25	\N
6	1	5	ANDRES SERRA ROJAS	S	2025-02-25	\N
7	1	8	ANICETO ORANTES SUAREZ	S	2025-02-25	\N
8	1	6	ANGEL BORJA OSORNO	S	2025-02-25	\N
9	1	10	ANTONIO DIAZ SOTO Y GAMA	S	2025-02-25	\N
10	1	9	ANTONIO CARRILLO FLORES	S	2025-02-25	\N
11	1	11	ANTONIO DOVALI JAIME	S	2025-02-25	\N
12	1	13	AURELIO BENASSINI VIZCAINO	S	2025-02-25	\N
13	1	12	AQUILINO VILLANUEVA  ARREOLA	S	2025-02-25	\N
14	1	17	CAMARA NAL. INDUSTRIA DE LA CONSTRUCCION	S	2025-02-25	\N
15	1	14	AURELIO GALINDO BERRON	S	2025-02-25	\N
16	1	18	CARLOS GRAEF FERNANDEZ	S	2025-02-25	\N
17	1	15	BERNARDO QUINTANA ARRIOJA	S	2025-02-25	\N
18	1	22	CESAR SEPULVEDA GUTIERREZ	S	2025-02-25	\N
19	1	16	BERNARDO SEPULVEDA GUTIERREZ	S	2025-02-25	\N
20	1	23	DANIEL COSSIO VILLEGAS	S	2025-02-25	\N
21	1	19	CARLOS PEREZ DEL TORO	S	2025-02-25	\N
22	1	24	DANIEL NIETO ROARO	S	2025-02-25	\N
23	1	20	CARLOS RAMIREZ ULLOA	S	2025-02-25	\N
24	1	25	DELIA OTERO MIRANDA	S	2025-02-25	\N
25	1	21	CATEDRA EXTRAORDINARIA IZTACALA	S	2025-02-25	\N
26	1	26	DOUGLAS SCOTT	S	2025-02-25	\N
27	1	27	EDUARDO BLANQUEL FRANCO	S	2025-02-25	\N
28	1	30	ELIAS SOURASKY	S	2025-02-25	\N
29	1	28	EDUARDO GARCIA MAYNES	S	2025-02-25	\N
30	1	34	ERASMO CATELLANOS QUINTO	S	2025-02-25	\N
31	1	29	EFREN CERVANTES ALTAMIRANO	S	2025-02-25	\N
32	1	36	ESTANISLAO MEJIA	S	2025-02-25	\N
33	1	31	ENRIQUE DEL MORAL	S	2025-02-25	\N
34	1	38	FAUSTINO MIRANDA GONZALEZ	S	2025-02-25	\N
35	1	32	ENRIQUE RIVERO BORREL	S	2025-02-25	\N
36	1	41	FERNANDO ESPINOZA GUTIERREZ	S	2025-02-25	\N
37	1	33	ENRIQUE RUELAS ESPINOSA	S	2025-02-25	\N
38	1	43	FRANCISCO DIAZ COVARRUBIAS	S	2025-02-25	\N
39	1	35	ERNESTO FLORES ZAVALA	S	2025-02-25	\N
40	1	44	FRANCISCO M. VAZQUEZ	S	2025-02-25	\N
41	1	37	EZEQUIEL A. CHAVEZ	S	2025-02-25	\N
42	1	45	GABINO BARREDA	S	2025-02-25	\N
43	1	39	FELIX PICHARDO ESTRADA	S	2025-02-25	\N
44	1	48	HECTOR GONZALEZ URIBE	S	2025-02-25	\N
45	1	40	FERNANDO DIEZ BARROSO	S	2025-02-25	\N
46	1	52	JAVIER BARROS SIERRA	S	2025-02-25	\N
47	1	42	FERNANDO OJESTO MARTINEZ	S	2025-02-25	\N
48	1	53	JAVIER GARCIA LASCURAIN	S	2025-02-25	\N
49	1	46	GABINO FRAGA	S	2025-02-25	\N
50	1	54	JESUS REYES HEROLES	S	2025-02-25	\N
51	1	47	GUSTAVO BAZ PRADA	S	2025-02-25	\N
52	1	55	JESUS ROMO ARMERIA	S	2025-02-25	\N
53	1	49	HENRI FAYOL	S	2025-02-25	\N
54	1	58	JOSE CASTILLO LARRAÑAGA	S	2025-02-25	\N
55	1	50	IGNACIO CHAVEZ	S	2025-02-25	\N
56	1	59	JOSE DE LA LUZ GOMEZ	S	2025-02-25	\N
57	1	51	IGNACIO GARCIA TELLEZ	S	2025-02-25	\N
58	1	60	JOSE E. MOTA	S	2025-02-25	\N
59	1	56	JORGE GONZALEZ REYNA	S	2025-02-25	\N
60	1	61	JOSE VASCONCELOS	S	2025-02-25	\N
61	1	57	JORGE SANCHEZ CORDERO	S	2025-02-25	\N
62	1	64	JUAN DIEGO TERCERO FARIAS	S	2025-02-25	\N
63	1	62	JOSE VILLAGRAN GARCIA	S	2025-02-25	\N
64	1	65	JULIAN RODRIGUEZ ADAME	S	2025-02-25	\N
65	1	63	JUAN DE LA ENCINA	S	2025-02-25	\N
66	1	66	JUVENTINA HERNANDEZ MARQUEZ	S	2025-02-25	\N
67	1	72	MARIANO HDEZ. BARRENECHEA	S	2025-02-25	\N
68	1	67	LEANDRO AZUARA PEREZ	S	2025-02-25	\N
69	1	73	MARIO DE LA CUEVA	S	2025-02-25	\N
70	1	68	LUCA PACCIOLI	S	2025-02-25	\N
71	1	74	MAURICIO M. CAMPOS	S	2025-02-25	\N
72	1	69	LUIS GARRIDO	S	2025-02-25	\N
73	1	75	MIGUEL LEON PORTILLA	S	2025-02-25	\N
74	1	70	MANUEL MARTINEZ BAEZ	S	2025-02-25	\N
75	1	77	ODON DE BUEN LOZANO	S	2025-02-25	\N
76	1	71	MANUEL OVILLA MANDUJANO	S	2025-02-25	\N
77	1	79	PORFIRIO PARRA	S	2025-02-25	\N
78	1	76	NABOR CARRILLO	S	2025-02-25	\N
79	1	80	RAFAEL LOZANO OROZCO	S	2025-02-25	\N
80	1	78	PEDRO HENRIQUEZ UREÑA	S	2025-02-25	\N
81	1	81	RAFAEL PRECIADO HERNANDEZ	S	2025-02-25	\N
82	1	82	RAFAEL ROJINA VILLEGAS	S	2025-02-25	\N
83	1	85	RAUL POUS ORTIZ	S	2025-02-25	\N
84	1	83	RAUL CERVANTES AHUMADA	S	2025-02-25	\N
85	1	86	ROBERTO CASAS ALATRISTE	S	2025-02-25	\N
86	1	84	RAUL HERNANDEZ PEON	S	2025-02-25	\N
87	1	88	RODOLFO ZEPEDA VILLARREAL	S	2025-02-25	\N
88	1	87	RODOLFO ROJO DE LA VEGA	S	2025-02-25	\N
89	1	94	SOLEDAD CASTAÑEDA MIRANDA	S	2025-02-25	\N
90	1	89	ROSARIO CASTELLANOS	S	2025-02-25	\N
91	1	96	GUILLERMO SOBERON ACEVEDO	S	2025-02-25	\N
92	1	90	SALOMON GONZALEZ BLANCO	S	2025-02-25	\N
93	1	91	SALVADOR ZUBIRAN ANCHONDO	S	2025-02-25	\N
94	1	92	SAMUEL RAMOS	S	2025-02-25	\N
95	1	93	SEFI	S	2025-02-25	\N
96	1	95	SOTERO PRIETO RODRIGUEZ	S	2025-02-25	\N
97	2	1	ABEL VICENCIO TOVAR	S	2025-02-25	\N
98	2	10	ELIAS SOURASKY	S	2025-02-25	\N
99	2	11	FEDERICO FERNANDEZ CANCINO	S	2025-02-25	\N
100	2	12	FERNANDO ALBA ANDRADE	S	2025-02-25	\N
101	2	14	GUILLERMO MASSIEU	S	2025-02-25	\N
102	2	13	GUILLERMO HARO BARRAZA	S	2025-02-25	\N
103	2	15	HAROLD JOHNSON	S	2025-02-25	\N
104	2	16	HELIA BRAVO HOLLIS	S	2025-02-25	\N
105	2	18	JOSE RUIZ DE LA HERRAN	S	2025-02-25	\N
106	2	17	JOSE GOMEZ ROBLEDA	S	2025-02-25	\N
107	2	19	JULIO MONGES CALDERA	S	2025-02-25	\N
108	2	2	ALEJANDRO MEDINA	S	2025-02-25	\N
109	2	20	MANUEL MARTINEZ BAEZ	S	2025-02-25	\N
110	2	22	MAURICIO M. CAMPOS	S	2025-02-25	\N
111	2	21	MARCOS MAZARI MENZER	S	2025-02-25	\N
112	2	23	RAFAEL SANTAMARINA SOLA	S	2025-02-25	\N
113	2	25	FAUSTINO MIRANDA GONZALEZ	S	2025-02-25	\N
114	2	24	SOLEDAD CASTAÑEDA MIRANDA	S	2025-02-25	\N
115	2	6	BERNARDO SEPULVEDA GUTIERREZ	S	2025-02-25	\N
116	2	26	JOSE VASCONCELOS	S	2025-02-25	\N
117	2	8	DOUGLAS SCOTT	S	2025-02-25	\N
118	2	3	ANICETO ORANTES SUAREZ	S	2025-02-25	\N
119	2	9	EFREN DEL POZO	S	2025-02-25	\N
120	2	4	ANTONIO CARRILLO FLORES	S	2025-02-25	\N
121	2	5	AQUILINO VILLANUEVA  ARREOLA	S	2025-02-25	\N
122	2	7	CARLOS GRAEF FERNANDEZ	S	2025-02-25	\N
123	3	1	PRIDE B	S	2025-02-25	\N
124	4	1	Doctor Honoris Causa	S	2025-02-25	\N
125	5	ESA 	Estancias Sabáticas	S	2025-02-25	\N
126	5	EIE 	Estancias de Investigación en el extranjero	S	2025-02-25	\N
127	5	EPE 	Estancias Posdoctorales en el extranjero	S	2025-02-25	\N
128	5	EPO 	Estudios de Postgrado	S	2025-02-25	\N
129	6	A   	Nivel A (Licenciatura)	S	2025-02-25	\N
130	6	A-18	Nivel A (art.36)	S	2025-02-25	\N
131	6	C   	Nivel C (Doctorado)	S	2025-02-25	\N
132	6	B   	Nivel B (Maestría)	S	2025-02-25	\N
133	6	D-18	Nivel D (Doctorado)	S	2025-02-25	\N
134	6	B-18	Nivel B (Licenciatura)	S	2025-02-25	\N
135	6	C-18	Nivel C (Maestría)	S	2025-02-25	\N
136	7	B   	B	S	2025-02-25	\N
137	7	0	Candidato	S	2025-02-25	\N
138	7	C   	C	S	2025-02-25	\N
139	7	A   	A	S	2025-02-25	\N
140	7	D   	D	S	2025-02-25	\N
141	7	F   	Fijo	S	2025-02-25	\N
142	8	1	Aportación artística y extensión de la cultura	S	2025-02-25	\N
143	8	2	Arquitectura y diseño	S	2025-02-25	\N
144	8	3	Creación artística y extensión de la cultura	S	2025-02-25	\N
145	8	5	Docencia en ciencias económico-administrativas	S	2025-02-25	\N
146	8	4	Docencia en artes	S	2025-02-25	\N
147	8	7	Docencia en ciencias naturales	S	2025-02-25	\N
148	8	6	Docencia en ciencias exactas	S	2025-02-25	\N
149	8	11	Docencia en humanidades	S	2025-02-25	\N
150	8	8	Docencia en ciencias sociales	S	2025-02-25	\N
151	8	15	Investigación en ciencias económico-administrativas	S	2025-02-25	\N
152	8	9	Docencia en educación media superior (ciencias exactas y naturales)	S	2025-02-25	\N
153	8	16	Investigación en ciencias exactas	S	2025-02-25	\N
154	8	10	Docencia en educación media superior (humanidades, ciencias sociales y económico-administrativas)	S	2025-02-25	\N
155	8	12	Innovación tecnológica	S	2025-02-25	\N
156	8	13	Innovación tecnológica y diseño industrial	S	2025-02-25	\N
157	8	14	Investigación en artes	S	2025-02-25	\N
158	8	17	Investigación en ciencias naturales	S	2025-02-25	\N
159	8	18	Investigación en ciencias sociales	S	2025-02-25	\N
160	8	19	Investigación en humanidades	S	2025-02-25	\N
161	9	2	Arquitectura y diseño	S	2025-02-25	\N
162	9	1	Aportación artística y extensión de la cultura	S	2025-02-25	\N
163	9	5	Docencia en ciencias económico-administrativas	S	2025-02-25	\N
164	9	3	Creación artística y extensión de la cultura	S	2025-02-25	\N
165	9	7	Docencia en ciencias naturales	S	2025-02-25	\N
166	9	4	Docencia en artes	S	2025-02-25	\N
167	9	11	Docencia en humanidades	S	2025-02-25	\N
168	9	6	Docencia en ciencias exactas	S	2025-02-25	\N
169	9	15	Investigación en ciencias económico-administrativas	S	2025-02-25	\N
170	9	8	Docencia en ciencias sociales	S	2025-02-25	\N
171	9	16	Investigación en ciencias exactas	S	2025-02-25	\N
172	9	9	Docencia en educación media superior (ciencias exactas y naturales)	S	2025-02-25	\N
173	9	10	Docencia en educación media superior (humanidades, ciencias sociales y económico-administrativas)	S	2025-02-25	\N
174	9	13	Innovación tecnológica y diseño industrial	S	2025-02-25	\N
175	9	14	Investigación en artes	S	2025-02-25	\N
176	9	17	Investigación en ciencias naturales	S	2025-02-25	\N
177	9	18	Investigación en ciencias sociales	S	2025-02-25	\N
178	9	19	Investigación en humanidades	S	2025-02-25	\N
179	10	2	2	S	2025-02-25	\N
180	11	1	Creador artístico	S	2025-02-25	\N
181	12	1	I	S	2025-02-25	\N
182	12	2	II	S	2025-02-25	\N
183	12	4	C	S	2025-02-25	\N
184	12	3	III	S	2025-02-25	\N
185	12	5	Emérito	S	2025-02-25	\N
186	11	2	Creador Emérito	S	2025-02-25	\N
\.

--
-- Data for Name: estudios_tutelados; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estudios_tutelados (id_persona, id_programa_posgrados, numero_cuenta_alumno, clave_semestre_actual, id_nivel_titulacion, tipo_participacion, tiempo_dedicacion, entidad, nombre_plan_estudios, clave_generacion, fecha_inicio, fecha_fin, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: etapa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.etapa (nombre, activo, created_at, updated_at) FROM stdin;
Solicitud	S	2024-12-13	\N
Primera Renovación	S	2024-12-13	\N
Segunda Renovación	S	2024-12-13	\N
Informe Final	S	2024-12-13	\N
Concluido	S	2024-12-13	\N
No Concluido	S	2024-12-13	\N
Por definir	S	2024-12-13	\N
\.



--
-- Data for Name: filiacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.filiacion (id_filiacion, id_pais, filiacion, organizacion, ciudad, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: fuente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuente (id_fuente, nombre, activo, created_at, updated_at) FROM stdin;
000	WOS(JCR)	S	2024-12-13	\N
010	SCOPUS(SJR)	S	2024-12-13	\N
015	PubMed	S	2024-12-13	\N
020	IN-RECS	S	2024-12-13	\N
030	Astrophysics Data System (ADS)	S	2024-12-13	\N
040	Bentham	S	2024-12-13	\N
050	Biological Abstracts	S	2024-12-13	\N
060	Chemical Abstracts	S	2024-12-13	\N
070	Development Abstracts	S	2024-12-13	\N
080	Directory of Open Access Journals (DOAJ)	S	2024-12-13	\N
090	Genamics Journal Seek	S	2024-12-13	\N
100	GeoAbstracts an International	S	2024-12-13	\N
110	Geographical Abstracts	S	2024-12-13	\N
120	Latindex	S	2024-12-13	\N
130	MathScinet de la American Mathematical Society	S	2024-12-13	\N
140	MediaFinder-Standard Periodical Directory	S	2024-12-13	\N
150	Medigraphic	S	2024-12-13	\N
160	Open J-Gate	S	2024-12-13	\N
170	Periódica	S	2024-12-13	\N
180	Publindex	S	2024-12-13	\N
190	Redalyc	S	2024-12-13	\N
200	Trade Science Inc (TSI)	S	2024-12-13	\N
210	EBSCO Host Lilacs	S	2024-12-13	\N
220	Irmicyt (CONACYT)	S	2024-12-13	\N
230	IRESIE	S	2024-12-13	\N
240	SciELO	S	2024-12-13	\N
250	Current Geographical Publications	S	2024-12-13	\N
260	GeoDados	S	2024-12-13	\N
270	Elsevier Geographical Publications	S	2024-12-13	\N
280	AGRICOLA (AGRICultural Online Access)	S	2024-12-13	\N
290	Bioengineering Abstracts	S	2024-12-13	\N
300	Biotechnology	S	2024-12-13	\N
320	Academic Search Complete	S	2024-12-13	\N
990	Otros	S	2024-12-13	\N
\.


--
-- Data for Name: fuente_nacional; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuente_nacional (id_fuente_nacional, nombre, activo, created_at, updated_at) FROM stdin;
001	INDAUTOR	S	2025-04-01 12:08:35.326764	\N
\.


--
-- Data for Name: grado_academico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.grado_academico (id_grado_academico, codigo_grado_academico, nombre, activo, created_at, updated_at) FROM stdin;
0	PAS	PASANTE	S	2024-12-13	\N
1	TEC	TÉCNICO	S	2024-12-13	\N
2	LIC	LICENCIATURA	S	2024-12-13	\N
3	ESP	ESPECIALIDAD	S	2024-12-13	\N
4	MAE	MAESTRÍA 	S	2024-12-13	\N
5	DOC	DOCTORADO	S	2024-12-13	\N
6	POS	POSDOCTORADO	S	2024-12-13	\N
\.

COPY public.gran_area (nombre, activo, created_at, updated_at) FROM stdin;
Antropología	S	2026-02-24	\N
Arqueología	S	2026-02-24	\N
Arquitectura	S	2026-02-24	\N
Arte	S	2026-02-24	\N
Astronomía	S	2026-02-24	\N
Biofísica Molecular	S	2026-02-24	\N
Bioquímica	S	2026-02-24	\N
Botánica	S	2026-02-24	\N
Ciencias Sociales	S	2026-02-24	\N
Derecho	S	2026-02-24	\N
Ecología	S	2026-02-24	\N
Economía	S	2026-02-24	\N
Escritura	S	2026-02-24	\N
Filología	S	2026-02-24	\N
Filosofía	S	2026-02-24	\N
Física	S	2026-02-24	\N
Física - Ingeniería	S	2026-02-24	\N
Geografía	S	2026-02-24	\N
Historia	S	2026-02-24	\N
Historia - Filosofía	S	2026-02-24	\N
Ingeniería	S	2026-02-24	\N
Letras	S	2026-02-24	\N
Literatura	S	2026-02-24	\N
Matemáticas	S	2026-02-24	\N
Medicina	S	2026-02-24	\N
Música	S	2026-02-24	\N
Neurobiología	S	2026-02-24	\N
Neurofisiología	S	2026-02-24	\N
Pintura	S	2026-02-24	\N
Poesía - Literatura	S	2026-02-24	\N
Política	S	2026-02-24	\N
Psicología	S	2026-02-24	\N
Psiquiatría	S	2026-02-24	\N
Química	S	2026-02-24	\N
Sismología	S	2026-02-24	\N
Sociología	S	2026-02-24	\N
Bellas Artes	S	2026-02-24	\N
Ciencias Agropecuarias	S	2026-02-24	\N
Ciencias de Ingeniería	S	2026-02-24	\N
Ciencias de la Salud	S	2026-02-24	\N
Ciencias de la Tierra	S	2026-02-24	\N
Económico Administrativas	S	2026-02-24	\N
Filológico Literarias	S	2026-02-24	\N
Físico Matemáticas	S	2026-02-24	\N
Histórico Filosóficas	S	2026-02-24	\N
Químico Biológicas	S	2026-02-24	\N
Artes Visuales	S	2026-02-24	\N
Composicion Musical	S	2026-02-24	\N
Coreografia	S	2026-02-24	\N
Direccion en Medios Audiovisuales	S	2026-02-24	\N
Dramaturgia	S	2026-02-24	\N
Dramaturgia y Afines	S	2026-02-24	\N
Medios Audiovisuales	S	2026-02-24	\N
Teatro	S	2026-02-24	\N
\.

--
-- Data for Name: historial_grados_academicos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.historial_grados_academicos (id_historial_grados_academicos, id_persona, id_grado_academico, fecha_fin, created_at, updated_at, fecha_inicio) FROM stdin;
\.


--
-- Data for Name: idioma; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.idioma (id_idioma, nombre, activo, created_at, updated_at) FROM stdin;
abk	Abjazio	S	2024-12-13	\N
aar	Afar	S	2024-12-13	\N
afr	Afrikaans	S	2024-12-13	\N
aka	Akan	S	2024-12-13	\N
sqi	Albanés	S	2024-12-13	\N
ger	Alemán	S	2024-12-13	\N
amh	Amharic	S	2024-12-13	\N
ara	Árabe	S	2024-12-13	\N
arc	Arameo	S	2024-12-13	\N
hye	Armenio	S	2024-12-13	\N
asm	Asamés	S	2024-12-13	\N
ava	Avaric	S	2024-12-13	\N
ave	Avestan	S	2024-12-13	\N
aym	Aymara	S	2024-12-13	\N
aze	Azerí	S	2024-12-13	\N
bam	Bambara	S	2024-12-13	\N
bak	Bashkir	S	2024-12-13	\N
ben	Bengalí	S	2024-12-13	\N
bel	Bielorruso	S	2024-12-13	\N
bih	Bihari	S	2024-12-13	\N
mya	Birmano	S	2024-12-13	\N
bis	Bislama	S	2024-12-13	\N
bos	Bosnio	S	2024-12-13	\N
bre	Bretón	S	2024-12-13	\N
bul	Búlgaro	S	2024-12-13	\N
cat	Catalán	S	2024-12-13	\N
cha	Chamorro	S	2024-12-13	\N
che	Checheno	S	2024-12-13	\N
ces	Checo	S	2024-12-13	\N
nya	Chichewa; Nyanja	S	2024-12-13	\N
chi	Chino	S	2024-12-13	\N
chv	Chuvash	S	2024-12-13	\N
kor	Coreano	S	2024-12-13	\N
cor	Córnico	S	2024-12-13	\N
cos	Corso	S	2024-12-13	\N
cre	Cree	S	2024-12-13	\N
hrv	Croata	S	2024-12-13	\N
dan	Danés	S	2024-12-13	\N
div	Divehi; Maldivo	S	2024-12-13	\N
dzo	Dzongkha	S	2024-12-13	\N
chu	Eslavo eclesiástico	S	2024-12-13	\N
slk	Eslovaco	S	2024-12-13	\N
slv	Esloveno	S	2024-12-13	\N
spa	Español	S	2024-12-13	\N
epo	Esperanto	S	2024-12-13	\N
est	Estonio	S	2024-12-13	\N
eus	Eusquera	S	2024-12-13	\N
ewe	Ewe	S	2024-12-13	\N
ewo	Ewondo	S	2024-12-13	\N
fao	Feroés	S	2024-12-13	\N
fij	Fidji	S	2024-12-13	\N
fin	Finés	S	2024-12-13	\N
fre	Francés	S	2024-12-13	\N
fry	Frisón occidental	S	2024-12-13	\N
ful	Fula; Pular	S	2024-12-13	\N
gla	Gaélico / gaélico escocés	S	2024-12-13	\N
cym	Galés	S	2024-12-13	\N
glg	Gallego	S	2024-12-13	\N
lug	Ganda	S	2024-12-13	\N
kat	Georgiano	S	2024-12-13	\N
gre	Griego	S	2024-12-13	\N
grn	Guaraní	S	2024-12-13	\N
guj	Gujarati	S	2024-12-13	\N
hat	Haitiano, criollo haitiano	S	2024-12-13	\N
hau	Hausa	S	2024-12-13	\N
heb	Hebreo	S	2024-12-13	\N
her	Herero	S	2024-12-13	\N
hin	Hindi	S	2024-12-13	\N
hmo	Hiri Motu	S	2024-12-13	\N
dut	Holandés	S	2024-12-13	\N
hun	Húngaro	S	2024-12-13	\N
ido	Ido	S	2024-12-13	\N
ibo	Igbo	S	2024-12-13	\N
ind	Indonesio	S	2024-12-13	\N
eng	Inglés	S	2024-12-13	\N
ina	Interlingua	S	2024-12-13	\N
ile	Interlingue	S	2024-12-13	\N
iku	Inuktitut	S	2024-12-13	\N
ipk	Inupiaq	S	2024-12-13	\N
gle	Irlandés	S	2024-12-13	\N
isl	Islandés	S	2024-12-13	\N
ita	Italiano	S	2024-12-13	\N
jpn	Japonés	S	2024-12-13	\N
jav	Javanés	S	2024-12-13	\N
kal	Kalaallisut, Greenlandic	S	2024-12-13	\N
kan	Kannada	S	2024-12-13	\N
kau	Kanuri	S	2024-12-13	\N
kas	Kashmiri	S	2024-12-13	\N
kaz	Kazakh	S	2024-12-13	\N
khm	Khmer	S	2024-12-13	\N
kik	Kikuyu, Gikuyu	S	2024-12-13	\N
kin	Kinyarwanda	S	2024-12-13	\N
kir	Kirguís	S	2024-12-13	\N
run	Kirundi	S	2024-12-13	\N
kom	Komi	S	2024-12-13	\N
kon	Kongo	S	2024-12-13	\N
kur	Kurdo	S	2024-12-13	\N
kua	Kwanyama	S	2024-12-13	\N
lao	Lao	S	2024-12-13	\N
lat	Latín	S	2024-12-13	\N
lav	Letón	S	2024-12-13	\N
lim	Limburgués	S	2024-12-13	\N
lin	Lingala	S	2024-12-13	\N
lit	Lituano	S	2024-12-13	\N
lub	Luba-Katanga	S	2024-12-13	\N
ltz	Luxemburgués	S	2024-12-13	\N
mkd	Macedonio	S	2024-12-13	\N
mal	Malayalam	S	2024-12-13	\N
msa	Malayo	S	2024-12-13	\N
mlg	Malgache	S	2024-12-13	\N
mlt	Maltés	S	2024-12-13	\N
glv	Manés	S	2024-12-13	\N
mri	Maori	S	2024-12-13	\N
mar	Marathi	S	2024-12-13	\N
mah	Marshallese	S	2024-12-13	\N
mon	Mongol	S	2024-12-13	\N
nau	Nauru	S	2024-12-13	\N
nav	Navajo, Navaho	S	2024-12-13	\N
ndo	Ndonga	S	2024-12-13	\N
nld	Neerlandés	S	2024-12-13	\N
nep	Nepalí	S	2024-12-13	\N
nde	North Ndebele	S	2024-12-13	\N
nor	Noruego	S	2024-12-13	\N
nob	Noruego (bokmal)	S	2024-12-13	\N
nno	Noruego (nynorsk)	S	2024-12-13	\N
iii	Nuosu	S	2024-12-13	\N
oci	Occitano (post 1500)	S	2024-12-13	\N
oji	Ojibwe, Ojibwa	S	2024-12-13	\N
ori	Oriya	S	2024-12-13	\N
orm	Oromo	S	2024-12-13	\N
oss	Ossetian, Ossetic	S	2024-12-13	\N
pli	Pali	S	2024-12-13	\N
pan	Panjabi, Punjabi	S	2024-12-13	\N
pus	Pashto, Pushto	S	2024-12-13	\N
fas	Persa	S	2024-12-13	\N
pol	Polaco	S	2024-12-13	\N
por	Portugués	S	2024-12-13	\N
que	Quechua	S	2024-12-13	\N
roh	Reto-románicas	S	2024-12-13	\N
ron	Rumano	S	2024-12-13	\N
rus	Ruso	S	2024-12-13	\N
sme	Sami septentrional	S	2024-12-13	\N
smo	Samoan	S	2024-12-13	\N
sag	Sango	S	2024-12-13	\N
san	Sanskrit	S	2024-12-13	\N
srd	Sardo	S	2024-12-13	\N
srp	Serbio	S	2024-12-13	\N
sna	Shona	S	2024-12-13	\N
snd	Sindhi	S	2024-12-13	\N
sin	Sinhala	S	2024-12-13	\N
som	Somalí	S	2024-12-13	\N
nbl	South Ndebele	S	2024-12-13	\N
sot	Southern Sotho	S	2024-12-13	\N
swe	Sueco	S	2024-12-13	\N
sun	Sundanese	S	2024-12-13	\N
swa	Swahili	S	2024-12-13	\N
ssw	Swati	S	2024-12-13	\N
tgl	Tagalog	S	2024-12-13	\N
tah	Tahitiano	S	2024-12-13	\N
tgk	Tajik	S	2024-12-13	\N
tam	Tamil	S	2024-12-13	\N
tat	Tatar	S	2024-12-13	\N
tel	Telugu	S	2024-12-13	\N
tha	Thai	S	2024-12-13	\N
bod	Tibetano	S	2024-12-13	\N
tir	Tigrinya	S	2024-12-13	\N
ton	Tonga (Tonga Islands)	S	2024-12-13	\N
tso	Tsonga	S	2024-12-13	\N
tsn	Tswana	S	2024-12-13	\N
tur	Turco	S	2024-12-13	\N
tuk	Turcomano	S	2024-12-13	\N
twi	Twi	S	2024-12-13	\N
ukr	Ucraniano	S	2024-12-13	\N
uig	Uighur, Uyghur	S	2024-12-13	\N
urd	Urdu	S	2024-12-13	\N
uzb	Uzbeko	S	2024-12-13	\N
ven	Venda	S	2024-12-13	\N
vie	Vietnamita	S	2024-12-13	\N
vol	Volapuk	S	2024-12-13	\N
wln	Walloon	S	2024-12-13	\N
wol	Wolof	S	2024-12-13	\N
xho	Xhosa	S	2024-12-13	\N
yid	Yídish	S	2024-12-13	\N
yor	Yoruba	S	2024-12-13	\N
zha	Zhuang, Chuang	S	2024-12-13	\N
zul	Zulu	S	2024-12-13	\N
\.


--
-- Data for Name: institucion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.institucion (id_institucion, id_tipo_institucion, nombre, activo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: naturaleza; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.naturaleza (id_naturaleza, nombre, activo, created_at, updated_at) FROM stdin;
HUM	Humanística	S	2024-12-13	\N
NID	No identificada	S	2024-12-13	\N
DOC	Docente	S	2024-12-13	\N
CIE	Científica	S	2024-12-13	\N
DIV	Divulgativa	S	2024-12-13	\N
\.


--
-- Data for Name: nivel_titulacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nivel_titulacion (id_nivel_titulacion, nombre, activo, created_at, updated_at) FROM stdin;
10	Licenciatura	S	2024-12-13	\N
15	Especialidad	S	2024-12-13	\N
19	Maestría	S	2024-12-13	\N
5	Doctorado	S	2024-12-13	\N
55	Ingeniería	S	2024-12-13	\N
75	Bachillerato	S	2024-12-13	\N
\.


--
-- Data for Name: nombramiento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nombramiento (id_nombramiento, id_persona, id_entidad, id_perfil, id_situacion_contractual, id_categoria, id_categoria_especifica, id_dedicacion, hora_semana, fecha_desde, fecha_hasta, codigo_programatico, peso, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: obra_tipo_medio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.obra_tipo_medio (id_obra_tipo_medio, nombre, activo, created_at, updated_at) FROM stdin;
ANA	Anales	S	2024-12-13	\N
CAT	Catálogo	S	2024-12-13	\N
ENC	Enciclopedia	S	2024-12-13	\N
LIB	Libro	S	2024-12-13	\N
LBE	Libro Electrónico	S	2024-12-13	\N
\.


--
-- Data for Name: pais; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pais (id_pais, nombre, nacionalidad, iso_3166_a2, iso_3166_a3, iso_3166_n, iso_antiguo, activo, created_at, updated_at) FROM stdin;
AUT	Austria	Austriaca	AT	A	40	38	S	2024-12-13	\N
AFG	Afganistan	Afgana	AF	AF	4	660	S	2024-12-13	\N
ALB	Albania	Albanesa	AL	AL	8	70	S	2024-12-13	\N
ALA	Islas Áland	Finlandesa	AX	ALA	248	\N	S	2024-12-13	\N
AND	Andorra	Andorrana	AD	AND	20	43	S	2024-12-13	\N
AGO	Angola	Angoleña	AO	AO	24	330	S	2024-12-13	\N
ARM	Armenia	Armenia	AM	AR	51	77	S	2024-12-13	\N
SAU	Arabia Saudi	Saudí	SA	ASA	682	632	S	2024-12-13	\N
ASM	Samoa Americana	Samoano estadounidense	AS	ASM	16	\N	S	2024-12-13	\N
ATF	Territorios Australes Franceses	De los Territorios Australes Franceses	TF	ATF	260	496	S	2024-12-13	\N
ATG	Antigua y Barbuda	Antigüense	AG	ATG	28	459	S	2024-12-13	\N
AUS	Australia	Australiana	AU	AUS	36	800	S	2024-12-13	\N
AZE	Azerbayan	Azerbayana	AZ	AZ	31	78	S	2024-12-13	\N
BEL	Bélgica	Belga	BE	B	56	2	S	2024-12-13	\N
BGD	Bangladesh	Bengalí	BD	BD	50	666	S	2024-12-13	\N
BEN	Benin	Beninense	BJ	BEN	204	284	S	2024-12-13	\N
BGR	Bulgaria	Búlgara	BG	BG	100	68	S	2024-12-13	\N
BHR	Bahréin	Bahreiní	BH	BHR	48	640	S	2024-12-13	\N
BLR	Bielorrusia	Bielorrusa	BY	BIE	112	73	S	2024-12-13	\N
BLM	San Bartolomé	San Bartolomé	BL	BLM	652	\N	S	2024-12-13	\N
BLZ	Belice	Belicense	BZ	BLZ	84	421	S	2024-12-13	\N
BMU	Bermudas	Bermudeña	BM	BMU	60	413	S	2024-12-13	\N
BOL	Bolivia	Boliviana	BO	BO	68	516	S	2024-12-13	\N
BIH	Bosnia-Herzegovina	Bosnia-Herzegovina	BA	BOH	70	93	S	2024-12-13	\N
BRA	Brasil	Brasileña	BR	BR	76	508	S	2024-12-13	\N
BRB	Barbados	Barbadiense	BB	BRB	52	469	S	2024-12-13	\N
BRN	Brunei	Bruneyense	BN	BRN	96	703	S	2024-12-13	\N
BHS	Bahamas	Bahameña	BS	BS	44	453	S	2024-12-13	\N
BTN	Bhután	Bhutanesa	BT	BTN	64	675	S	2024-12-13	\N
BVT	Isla Bouvet	Isla Bouvet	BV	BVT	74	\N	S	2024-12-13	\N
CUB	Cuba	Cubana	CU	C	192	448	S	2024-12-13	\N
CMR	Camerun	Camerunesa	CM	CA	120	302	S	2024-12-13	\N
COM	Comores	Comorense	KM	CAM	174	375	S	2024-12-13	\N
CCK	Islas Cocos	Cocana	CC	CCK	166	\N	S	2024-12-13	\N
CAN	Canada	Canadiense	CA	CDN	124	404	S	2024-12-13	\N
CIV	Costa de Marfil	Marfileña	CI	CI	384	272	S	2024-12-13	\N
LKA	Sri Lanka	Esrilanquesa	LK	CL	144	669	S	2024-12-13	\N
COL	Colombia	Colombiana	CO	CO	170	480	S	2024-12-13	\N
COK	Islas Cook	Cookiana	CK	COK	184	818	S	2024-12-13	\N
KOR	Corea del Sur	Surcoreana	KR	COR	410	728	S	2024-12-13	\N
CRI	Costa Rica	Costarricense	CR	CR	188	436	S	2024-12-13	\N
HRV	Croacia	Croata	HR	CRO	191	92	S	2024-12-13	\N
CPV	Cabo Verde	Caboverdiana	CV	CV	132	247	S	2024-12-13	\N
CXR	Islas Christmas	Australiana	CX	CXR	162	\N	S	2024-12-13	\N
CYP	Chipre	Chipriota	CY	CY	196	600	S	2024-12-13	\N
CYM	Islas Caimán	Caimanesa	KY	CYM	136	463	S	2024-12-13	\N
CZE	República Checa	Checa	CZ	CZE	203	61	S	2024-12-13	\N
CHE	Suiza	Suiza	CH	CH	756	36	S	2024-12-13	\N
DEU	Alemania	Alemana	DE	D	276	4	S	2024-12-13	\N
DJI	Yibuti	Yibutiense	DJ	DJI	262	338	S	2024-12-13	\N
DNK	Dinamarca	Danesa	DK	DK	208	8	S	2024-12-13	\N
DOM	República Dominicana	Dominicana	DO	DOM	214	456	S	2024-12-13	\N
DZA	Argelia	Argelina	DZ	DZ	12	208	S	2024-12-13	\N
ARE	Emiratos Arabes Unidos	Emiratí	AE	EA	784	647	S	2024-12-13	\N
KEN	Kenia	Keniata	KE	EAK	404	346	S	2024-12-13	\N
TZA	Tanzania	Tanzana	TZ	EAT	834	352	S	2024-12-13	\N
UGA	Uganda	Ugandesa	UG	EAU	800	350	S	2024-12-13	\N
ECU	Ecuador	Ecuatoriana	EC	EC	218	500	S	2024-12-13	\N
ETH	Etiopia	Etíope	ET	EP	231	334	S	2024-12-13	\N
ERI	Eritrea	Eritrea	ER	ERI	232	336	S	2024-12-13	\N
EST	Estonia	Estonia	EE	ES	233	53	S	2024-12-13	\N
SVN	Eslovenia	Eslovena	SI	ESL	705	91	S	2024-12-13	\N
ESP	España	Española	ES	ESP	724	11	S	2024-12-13	\N
EGY	Egipto	Egipcia	EG	ET	818	220	S	2024-12-13	\N
FRA	Francia	Francesa	FR	F	250	1	S	2024-12-13	\N
FJI	Fidji	Fijiana	FJ	FJI	242	815	S	2024-12-13	\N
LIE	Liechtenstein	Liechtensteinense	LI	FL	438	23	S	2024-12-13	\N
FLK	Islas Malvinas	Islas Malvinas	FK	FLK	238	529	S	2024-12-13	\N
FRO	Islas Faroe	Feroa	FO	FRO	234	41	S	2024-12-13	\N
FSM	Micronesia	Micronesa	FM	FSM	583	823	S	2024-12-13	\N
GEO	Georgia	Georgiana	GE	G	268	76	S	2024-12-13	\N
GAB	Gabón	Gabonesa	GA	GA	266	314	S	2024-12-13	\N
GBR	Reino Unido	Británica	GB	GB	826	6	S	2024-12-13	\N
GIB	Gibraltar	Gibraltareña	GI	GBZ	292	44	S	2024-12-13	\N
GTM	Guatemala	Guatemalteca	GT	GCA	320	416	S	2024-12-13	\N
GGY	Guernsey	De Guernsey	GG	GGY	831	\N	S	2024-12-13	\N
GHA	Ghana	Ghanesa	GH	GH	288	276	S	2024-12-13	\N
GLP	Guadalupe	De Guadalupe	GP	GLP	312	\N	S	2024-12-13	\N
GRC	Grecia	Griega	GR	GR	300	9	S	2024-12-13	\N
GRL	Groenlandia	Groenlandesa	GL	GRL	304	406	S	2024-12-13	\N
GIN	Guinea	Guineana	GN	GU	324	260	S	2024-12-13	\N
GNQ	Guinea Ecuatorial	Ecuatoguineana	GQ	GUE	226	310	S	2024-12-13	\N
GUF	Guayana Francesa	Francoguayanesa	GF	GUF	254	\N	S	2024-12-13	\N
GUM	Guam	Guamesa	GU	GUM	316	\N	S	2024-12-13	\N
GNB	Guinea-Bissau	Guineana	GW	GUP	624	257	S	2024-12-13	\N
GUY	Guyana	Guyanesa	GY	GUY	328	488	S	2024-12-13	\N
HUN	Hungria	Húngara	HU	H	348	64	S	2024-12-13	\N
HND	Honduras	Hondureña	HN	HD	340	424	S	2024-12-13	\N
HKG	Hong Kong	China	HK	HK	344	740	S	2024-12-13	\N
JOR	Jordania	Jordana	JO	HKJ	400	628	S	2024-12-13	\N
HMD	Islas Heard y McDonald	De las Islas Heard y McDonald	HM	HMD	334	\N	S	2024-12-13	\N
BFA	Burkina Faso	Burkinabesa	BF	HV	854	236	S	2024-12-13	\N
ITA	Italia	Italiana	IT	I	380	5	S	2024-12-13	\N
ISR	Israel	Israelí	IL	IL	376	624	S	2024-12-13	\N
IMN	Isla de Man	Manesa	IM	IMN	833	\N	S	2024-12-13	\N
IND	India	India	IN	IND	356	664	S	2024-12-13	\N
IOT	Territorio Británico del Océano Índico	Chaguense	IO	IOT	86	357	S	2024-12-13	\N
IRN	Irán	Iraní	IR	IR	364	616	S	2024-12-13	\N
IRL	Irlanda	Irlandesa	IE	IRL	372	7	S	2024-12-13	\N
IRQ	Irak	Iraquí	IQ	IRQ	368	612	S	2024-12-13	\N
ISL	Islandia	Islandesa	IS	IS	352	24	S	2024-12-13	\N
JPN	Japón	Japonesa	JP	J	392	732	S	2024-12-13	\N
JAM	Jamaica	Jamaicana	JM	JA	388	464	S	2024-12-13	\N
JEY	Jersey	De Jersey	JE	JEY	832	\N	S	2024-12-13	\N
KAZ	Kazajstán	Kazajstana	KZ	KAZ	398	79	S	2024-12-13	\N
KHM	Camboya	Camboyana	KH	KHM	116	696	S	2024-12-13	\N
KIR	Kiribati	Kiribatina	KI	KI	296	812	S	2024-12-13	\N
KGZ	Kirguizstan	Kirguistana	KG	KIR	417	83	S	2024-12-13	\N
KNA	San Cristóbal y Nieves	Sancristobaleña	KN	KNA	659	449	S	2024-12-13	\N
KWT	Kuwait	Kuwaití	KW	KWT	414	636	S	2024-12-13	\N
LUX	Luxemburgo	Luxemburguesa	LU	L	442	12	S	2024-12-13	\N
LAO	Laos	Laosiana	LA	LAO	418	684	S	2024-12-13	\N
LBY	Libia	Libia	LY	LAR	434	216	S	2024-12-13	\N
LBR	Liberia	Liberiana	LR	LEB	430	268	S	2024-12-13	\N
LTU	Lituania	Lituana	LT	LIT	440	55	S	2024-12-13	\N
LSO	Lesotho	Lesothense	LS	LS	426	395	S	2024-12-13	\N
LVA	Letonia	Letona	LV	LT	428	54	S	2024-12-13	\N
MLT	Malta	Maltesa	MT	M	470	46	S	2024-12-13	\N
MAR	Marruecos	Marroquí	MA	MA	504	204	S	2024-12-13	\N
MDV	Maldivas	Maldivense	MV	MAD	462	667	S	2024-12-13	\N
MYS	Malasia	Malaya	MY	MAL	458	701	S	2024-12-13	\N
MCO	Mónaco	Monegasca	MC	MC	492	22	S	2024-12-13	\N
MAC	Macao	China	MO	MCO	446	743	S	2024-12-13	\N
MEX	México	Mexicana	MX	MEX	484	412	S	2024-12-13	\N
MNG	Mongolia	Mongoleña	MN	MG	496	716	S	2024-12-13	\N
MHL	Islas Marshall	Marshalesa	MH	MHL	584	824	S	2024-12-13	\N
MKD	Macedonia	Macedona	MK	MKD	807	96	S	2024-12-13	\N
MMR	Myanmar	Birmana	MM	MMR	104	676	S	2024-12-13	\N
MNE	Montenegro	Montenegrina	ME	MNE	499	\N	S	2024-12-13	\N
MDA	Moldavia	Moldava	MD	MOL	498	74	S	2024-12-13	\N
MUS	Mauricio	Mauriciana	MU	MS	480	373	S	2024-12-13	\N
MSR	Montserrat	De Montserrat	MS	MSR	500	\N	S	2024-12-13	\N
MTQ	Martinica	Martiniqueño	MQ	MTQ	474	462	S	2024-12-13	\N
MWI	Malawi	Malauina	MW	MW	454	386	S	2024-12-13	\N
MYT	Mayotte	Mayotesa	YT	MYT	175	377	S	2024-12-13	\N
MOZ	Mozambique	Mozambiqueña	MZ	MZ	508	366	S	2024-12-13	\N
NOR	Noruega	Noruega	NO	N	578	28	S	2024-12-13	\N
ANT	Antillas Holandesas	Antillana	AN	NA	530	478	S	2024-12-13	\N
NCL	Nueva Caledonia	Neocaledonia	NC	NCL	540	\N	S	2024-12-13	\N
NFK	Islas Norkfolk	De las Islas Norkfolk	NF	NFK	574	\N	S	2024-12-13	\N
NIC	Nicaragua	Nicaragüense	NI	NIC	558	432	S	2024-12-13	\N
NER	Niger	Nigerina	NE	NIG	562	240	S	2024-12-13	\N
NIU	Niue	Niuana	NU	NIU	570	\N	S	2024-12-13	\N
NLD	Países Bajos	Neerlandesa	NL	NL	528	3	S	2024-12-13	\N
NPL	Nepal	Nepalesa	NP	NP	524	672	S	2024-12-13	\N
NRU	Nauru	Nauruense	NR	NU	520	803	S	2024-12-13	\N
NZL	Nueva Zelanda	Neozelandesa	NZ	NZ	554	804	S	2024-12-13	\N
OMN	Omán	Omaní	OM	OMN	512	649	S	2024-12-13	\N
PRT	Portugal	Portuguesa	PT	P	620	10	S	2024-12-13	\N
PAN	Panamá	Panameña	PA	PA	591	442	S	2024-12-13	\N
PAK	Pakistán	Pakistaní	PK	PAK	586	662	S	2024-12-13	\N
PCN	Islas Pitcairn	Pitcairnesa	PN	PCN	612	813	S	2024-12-13	\N
PER	Perú	Peruana	PE	PE	604	504	S	2024-12-13	\N
PHL	Filipinas	Filipina	PH	PI	608	708	S	2024-12-13	\N
POL	Polonia	Polaca	PL	PL	616	60	S	2024-12-13	\N
PLW	Islas Palaos	Palauana	PW	PLW	585	\N	S	2024-12-13	\N
PNG	Papua Nueva Guinea	Papú neoguineana	PG	PN	598	801	S	2024-12-13	\N
PRI	Puerto Rico	Portorriqueña	PR	PR	630	401	S	2024-12-13	\N
PSE	Palestina	Palestina	PS	PSE	275	\N	S	2024-12-13	\N
PRY	Paraguay	Paraguaya	PY	PY	600	520	S	2024-12-13	\N
PYF	Polinesia Francesa	Francopolinesa	PF	PYF	258	822	S	2024-12-13	\N
QAT	Qatar	Catarí	QA	Q	634	644	S	2024-12-13	\N
ROU	Rumania	Rumana	RO	R	642	66	S	2024-12-13	\N
ARG	Argentina	Argentina	AR	RA	32	528	S	2024-12-13	\N
BWA	Botswana	Botsuanesa	BW	RB	72	391	S	2024-12-13	\N
TWN	Taiwan	Taiwanesa	TW	RC	158	736	S	2024-12-13	\N
CAF	República Centro Africana	Centroafricana	CF	RCA	140	306	S	2024-12-13	\N
COG	Congo	Congoleña	CG	RCB	178	318	S	2024-12-13	\N
CHL	Chile	Chilena	CL	RCH	152	512	S	2024-12-13	\N
REU	Reunión	Reunionesa	RE	REU	638	\N	S	2024-12-13	\N
HTI	Haiti	Haitiana	HT	RH	332	452	S	2024-12-13	\N
IDN	Indonesia	Indonesia	ID	RI	360	700	S	2024-12-13	\N
MRT	Mauritania	Mauritana	MR	RIM	478	228	S	2024-12-13	\N
LBN	Libano	Libanesa	LB	RL	422	604	S	2024-12-13	\N
MDG	Madagascar	Malgache	MG	RM	450	370	S	2024-12-13	\N
MLI	Mali	Malinesa	ML	RMM	466	232	S	2024-12-13	\N
PRK	Corea del Norte	Norcoreana	KP	ROK	408	724	S	2024-12-13	\N
CHN	China	China	CN	RPC	156	720	S	2024-12-13	\N
SMR	San Marino	Sanmarinense	SM	RSM	674	47	S	2024-12-13	\N
ZWE	Zimbabue	Zimbabuesa	ZW	RSR	716	382	S	2024-12-13	\N
BDI	Burundi	Burundesa	BI	RU	108	328	S	2024-12-13	\N
RUS	Rusia	Rusa	RU	RUS	643	75	S	2024-12-13	\N
RWA	Ruanda	Ruandesa	RW	RWA	646	324	S	2024-12-13	\N
SWE	Suecia	Sueca	SE	S	752	30	S	2024-12-13	\N
SLV	El Salvador	Salvadoreña	SV	SA	222	428	S	2024-12-13	\N
SDN	Sudán	Sudanesa	SD	SDN	736	224	S	2024-12-13	\N
FIN	Finlandia	Finlandesa	FI	SF	246	32	S	2024-12-13	\N
SGP	Singapur	Singapureña	SG	SGP	702	706	S	2024-12-13	\N
SGS	Georgia del Sur e Islas Sandwich del Sur	De Georgia del Sur e Islas Sandwich del Sur	GS	SGS	239	\N	S	2024-12-13	\N
ESH	Sahara Occidental	Sahariano	EH	SH	732	892	S	2024-12-13	\N
SHN	Santa Elena	Santahelena	SH	SHN	654	329	S	2024-12-13	\N
SJM	Islas Svalbard y Jan Mayen	De las Islas Svalbard y Jan Mayen	SJ	SJM	744	\N	S	2024-12-13	\N
SLB	Salomón	Salomonense	SB	SL	90	806	S	2024-12-13	\N
SUR	Surinam	Surinamita	SR	SME	740	492	S	2024-12-13	\N
SEN	Senegal	Senegalesa	SN	SN	686	248	S	2024-12-13	\N
SOM	Somalia	Somalí	SO	SP	706	342	S	2024-12-13	\N
SPM	San Pedro y Miquelón	Sanpedrino	PM	SPM	666	408	S	2024-12-13	\N
SRB	Serbia	Serbia	RS	SRB	688	94	S	2024-12-13	\N
STP	Santo Tomé y Príncipe	Santotomense	ST	STP	678	311	S	2024-12-13	\N
SVK	Eslovaquia	Eslovaca	SK	SVK	703	63	S	2024-12-13	\N
NAM	Namibia	Namibiana	NA	SWA	516	389	S	2024-12-13	\N
SWZ	Suazilandia	Swazelandesa	SZ	SWZ	748	393	S	2024-12-13	\N
SYC	Seychelles	Seychellense	SC	SY	690	355	S	2024-12-13	\N
SYR	Siria	Siria	SY	SYR	760	608	S	2024-12-13	\N
THA	Tailandia	Tailandesa	TH	T	764	680	S	2024-12-13	\N
TCA	Islas Turcas y Caicos	Turcocaiqueña	TC	TCA	796	454	S	2024-12-13	\N
TCD	Chad	Chadí	TD	TD	148	244	S	2024-12-13	\N
TGO	Togo	Togolesa	TG	TG	768	280	S	2024-12-13	\N
TJK	Tayikistán	Tayikistana	TJ	TJK	762	82	S	2024-12-13	\N
TKL	Tokelau	Tokelauana	TK	TKL	772	\N	S	2024-12-13	\N
TLS	Timor-Leste	Timorense	TL	TLS	626	893	S	2024-12-13	\N
TUN	Túnez	Tunecina	TN	TN	788	212	S	2024-12-13	\N
TON	Tonga	Tongana	TO	TNG	776	817	S	2024-12-13	\N
TUR	Turquia	Turca	TR	TR	792	52	S	2024-12-13	\N
TTO	Trinidad y Tobago	Tobaguense	TT	TT	780	472	S	2024-12-13	\N
TKM	Turkmenistan	Turcomana	TM	TUR	795	80	S	2024-12-13	\N
TUV	Tuvalu	Tuvaluense	TV	TVL	798	807	S	2024-12-13	\N
URY	Uruguay	Uruguaya	UY	U	858	524	S	2024-12-13	\N
UKR	Ucrania	Ucraniana	UA	UKR	804	72	S	2024-12-13	\N
USA	Estados Unidos America	Estadounidense	US	USA	840	400	S	2024-12-13	\N
UZB	Uzbekistán	Uzbeka	UZ	UZB	860	81	S	2024-12-13	\N
VAT	Ciudad del Vaticano	Vaticana	VA	V	336	45	S	2024-12-13	\N
VCT	San Vicente y las Granadinas	Sanvicentina	VC	VCT	670	467	S	2024-12-13	\N
VGB	Islas Vírgenes Británicas	Vírgenense británica	VG	VGB	92	461	S	2024-12-13	\N
VIR	Islas Vírgenes de los Estados Unidos de América	Vírgenense	VI	VIR	850	457	S	2024-12-13	\N
VNM	Vietnam	Vietnamita	VN	VN	704	690	S	2024-12-13	\N
VUT	Vanuatu	Vanuatense	VU	VNT	548	816	S	2024-12-13	\N
GMB	Gambia	Gambiana	GM	WAG	270	252	S	2024-12-13	\N
SLE	Sierra Leona	Sierraleonesa	SL	WAL	694	264	S	2024-12-13	\N
NGA	Nigeria	Nigeriana	NG	WAN	566	288	S	2024-12-13	\N
DMA	Dominica	Dominiquesa	DM	WD	212	460	S	2024-12-13	\N
GRD	Granada	Granadina	GD	WG	308	473	S	2024-12-13	\N
LCA	Santa Lucia	Santaluciana	LC	WL	662	465	S	2024-12-13	\N
WLF	Wallis y Futuna	Walisiana	WF	WLF	876	811	S	2024-12-13	\N
WSM	Samoa Occidental	Samoana	WS	WS	882	819	S	2024-12-13	\N
YEM	Yemen	Yemení	YE	YE	887	653	S	2024-12-13	\N
VEN	Venezuela	Venezolana	VE	YV	862	484	S	2024-12-13	\N
ZMB	Zambia	Zambiana	ZM	Z	894	378	S	2024-12-13	\N
ZAF	República Sudafricana	Sudafricana	ZA	ZA	710	388	S	2024-12-13	\N
\.


--
-- Data for Name: patente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patente (id_patente, numero_solicitud, fecha_presentacion, numero_concesion, fecha_concesion, prioridad, titulo, resumen, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: patente_entidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patente_entidad (id_patente_entidad, id_patente, entidad, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: patentes_clasificaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patentes_clasificaciones (id_patentes_clasificaciones, id_patente, id_seccion, id_clase, codigo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: patentes_inventores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patentes_inventores (id_patentes_inventores, id_persona, id_patente, nombre_externo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: perfil; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.perfil (id_perfil, nombre, activo, created_at, updated_at) FROM stdin;
010	INVESTIGADOR	S	2024-12-13	\N
020	PROFESOR DE CARRERA	S	2024-12-13	\N
030	TECNICO ACADEMICO	S	2024-12-13	\N
040	PROFESOR	S	2024-12-13	\N
050	AYUDANTE	S	2024-12-13	\N
060	JUBILADO	S	2024-12-13	\N
070	JUBILADO EMERITO	S	2024-12-13	\N
999	OTROS	S	2024-12-13	\N
\.


--
-- Data for Name: persona; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.persona (id_persona, id_pais, id_grado_academico, numero_empleado, apellido_paterno, apellido_materno, nombre, rfc, curp, orcid, cvu, researcherid, scopusid, fundanetid, codigo_sexo, fecha_nacimiento, fecha_alta, antiguedad, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: personas_scopus_id; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personas_scopus_id (id_personas_scopus_id, id_persona, scopusid, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: procedencia; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.procedencia (id_procedencia, nombre, activo, created_at, updated_at) FROM stdin;
X	Externo	S	2024-12-13	\N
T	Interno	S	2024-12-13	\N
N	Institucionales	S	2024-12-13	\N
I	Interna	S	2024-12-13	\N
E	Externa	S	2024-12-13	\N
C	Conjunto	S	2024-12-13	\N
\.


--
-- Data for Name: programa_posgrados; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.programa_posgrados (id_programa_posgrados, codigo_programa_posgrados, nombre, activo, created_at, updated_at) FROM stdin;
101	PCA	Posgrado en Ciencias de la Administración	S	2024-12-13	\N
102	PD	Posgrado en Derecho	S	2024-12-13	\N
103	PCPS	Posgrado en Ciencias Políticas y Sociales	S	2024-12-13	\N
104	PE	Posgrado en Economía	S	2024-12-13	\N
105	MDHA	Maestría y Doctorado en Historia del Arte	S	2024-12-13	\N
106	MDLI	Maestría y Doctorado en Lingüística	S	2024-12-13	\N
107	MDH	Maestría y Doctorado en Historia	S	2024-12-13	\N
108	PA	Posgrado en Antropología	S	2024-12-13	\N
109	MDF	Maestría y Doctorado en Filosofía	S	2024-12-13	\N
110	MDP	Maestría y Doctorado en Pedagogía	S	2024-12-13	\N
111	MDBEI	Maestría y Doctorado en Bibliotecología y Estudios de la Información	S	2024-12-13	\N
112	MDFC	Maestría y Doctorado en Filosofía de la Ciencia	S	2024-12-13	\N
113	MDL	Maestría y Doctorado en Letras	S	2024-12-13	\N
114	PG	Posgrado en Geografía	S	2024-12-13	\N
115	PEL	Posgrado en Estudios Latinoamericanos	S	2024-12-13	\N
116	MDEM	Maestría y Doctorado en Estudios Mesoamericanos	S	2024-12-13	\N
117	MDA	Maestría y Doctorado en Arquitectura	S	2024-12-13	\N
118	MAVPPAD	Programa de Posgrado en Artes y Diseño	S	2024-12-13	\N
119	MDCAPAS	Posgrado en Astrofísica	S	2024-12-13	\N
120	PCF	Posgrado en Ciencias Físicas	S	2024-12-13	\N
121	PCIC	Posgrado en Ciencia e Ingeniería de la Computación	S	2024-12-13	\N
122	PCIM	Posgrado en Ciencia e Ingeniería de Materiales	S	2024-12-13	\N
123	MDU	Maestría y Doctorado en Urbanismo	S	2024-12-13	\N
124	PCT	Posgrado en Ciencias de la Tierra	S	2024-12-13	\N
125	MDI	Maestría y Doctorado en Ingeniería	S	2024-12-13	\N
126	MDCMOS	Maestría y Doctorado en Ciencias Médicas, Odontológicas y de la Salud	S	2024-12-13	\N
127	DCB	Doctorado en Ciencias Biomédicas	S	2024-12-13	\N
128	MDCB	Maestría y Doctorado en Ciencias Bioquímicas	S	2024-12-13	\N
129	MDPS	Maestría y Doctorado en Psicología	S	2024-12-13	\N
130	MDCPSA	Maestría y Doctorado en Ciencias de la Producción y de la Salud Animal	S	2024-12-13	\N
131	PCML	Posgrado en Ciencias del Mar y Limnología	S	2024-12-13	\N
132	MDCQ	Maestría y Doctorado en Ciencias Químicas	S	2024-12-13	\N
133	MCN	Maestría en Ciencias (Neurobiología)	S	2024-12-13	\N
134	PCB	Posgrado en Ciencias Biológicas	S	2024-12-13	\N
135	MDCM	Maestría y Doctorado en Ciencias Matemáticas	S	2024-12-13	\N
136	PDI	Posgrado en Diseño Industrial	S	2024-12-13	\N
137	ME	Maestría en Enfermería	S	2024-12-13	\N
138	MADEMS	Maestría en Docencia para la Educación Media Superior	S	2024-12-13	\N
139	MTS	Maestría en Trabajo Social	S	2024-12-13	\N
140	MDM	Maestría y Doctorado en Música	S	2024-12-13	\N
150	PECM	Plan de Estudios Combinados en Medicina (Licenciatura y Doctorado)	S	2024-12-13	\N
158	PCS	Posgrado en Ciencias de la Sostenibilidad	S	2024-12-13	\N
\.


--
-- Data for Name: proyecto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.proyecto (id_proyecto, id_area, id_tipo_proyecto, id_convocatoria_proyectos, id_procedencia, id_disciplina, id_especialidad, id_etapa, id_situacion, nombre, codigo, fecha_inicio, fecha_fin, observaciones, fecha_situacion, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: proyecto_persona; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.proyecto_persona (id_proyecto_persona, id_proyecto, id_persona, id_tipo_participacion_proyecto, externo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: public_obras_filiaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.public_obras_filiaciones (id_public_obras_filiaciones, id_publicacion, ref_filiacion_cat, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: publicacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publicacion (id_publicacion, id_obra_tipo_medio, id_ambito, id_idioma, id_naturaleza, id_pais, id_alcance, id_tipo_colaboracion_obra, id_estado, id_revista_tipo_medio, id_tipo_colaboracion_revista, ref_obra, obra_isbn, obra_codigo_propio, revista_codigo_propio, revista_titulo, obra_titulo, obra_coleccion, obra_numero_edicion, lugar_edicion, editorial, editorial_propia, arbitrada, direccion_electronica, titulo, fecha_publicacion, pagina_inicial, pagina_final, ejemplar_volumen, sub_volumen, doi, codigo_propio, acceso_electronico, abstract, numero_citas, palabras_clave, observaciones, citas_recibidas, wosid, pubmedid, medio_ambiente, scopusid, fecha_envio, fecha_aceptacion, fecha_ahead_of_print, revistaissn, revista_titulo_abreviado, factor_impacto_jcr, cuartil_jcr, decil_jcr, categoria_jcr, factor_impacto_sjr, cuartil_sjr, decil_sjr, categoria_sjr, tipo, created_at, updated_at, id_fuente_nacional) FROM stdin;
\.


--
-- Data for Name: publicaciones_autores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publicaciones_autores (id_publicaciones_autores, id_persona, id_publicacion, id_calidad_de_publicaciones_autores, tipo_autor, firma, autor_correspondencia, posicion, nombre_externo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: publicaciones_fuentes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publicaciones_fuentes (id_publicaciones_fuentes, id_publicacion, id_fuente, localizador, citas_recibidas, cuartil, decil, categoria, factor_impacto, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: reportes_autores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reportes_autores (id_reportes_autores, id_reportes_tecnicos, id_persona, id_calidad_de_reportes_autores, autor_correspondencia, tipo_autor, firma, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: reportes_tecnicos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reportes_tecnicos (id_reportes_tecnicos, id_entidad_solicita, id_idioma, id_ambito, id_naturaleza, id_alcance_reportes_tecnicos, titulo, fecha_publicacion, pagina_inicial, pagina_final, doi, codigo_propio, acceso_electronico, abstract, palabras_clave, observaciones, medio_ambiente, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: revista_tipo_medio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.revista_tipo_medio (id_revista_tipo_medio, nombre, activo, created_at, updated_at) FROM stdin;
REV	Revista	S	2024-12-13	\N
PER	Periódico	S	2024-12-13	\N
BOL	Boletín	S	2024-12-13	\N
\.


--
-- Data for Name: seccion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seccion (id_seccion, nombre, activo, created_at, updated_at) FROM stdin;
A	NECESIDADES CORRIENTES DE LA VIDA	S	2024-12-13	\N
B	TECNICAS INDUSTRIALES DIVERSAS; TRANSPORTES	S	2024-12-13	\N
C	QUIMICA; METALURGIA	S	2024-12-13	\N
D	TEXTILES; PAPEL	S	2024-12-13	\N
E	CONSTRUCCIONES FIJAS	S	2024-12-13	\N
F	MECANICA; ILUMINACION; CALEFACCION; ARMAMENTO; VOLADURA	S	2024-12-13	\N
G	FISICA	S	2024-12-13	\N
H	ELECTRICIDAD	S	2024-12-13	\N
\.


--
-- Data for Name: situacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.situacion (id_situacion, nombre, activo, created_at, updated_at) FROM stdin;
A	Activo	S	\N	\N
I	Inactivo	S	\N	\N
\.


--
-- Data for Name: situacion_contractual; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.situacion_contractual (id_situacion_contractual, nombre, activo, created_at, updated_at) FROM stdin;
DE	Definitivo	S	2024-12-13	\N
ND	No Definitivo	S	2024-12-13	\N
\.


--
-- Data for Name: tarea_carga; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tarea_carga (id_tarea_carga, nombre, id_estado_carga) FROM stdin;
\.


--
-- Data for Name: tesis1; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tesis1 (id_tesis1, id_tipo_tesis, id_pais, id_entidad, id_tesis_en_origen, fecha_examen, ciudad_lectura, observaciones, url, codigo, titulo, created_at, updated_at, tema) FROM stdin;
\.


--
-- Data for Name: tesis_participantes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tesis_participantes (id_tesis_participantes, id_persona, id_tesis1, id_calidad_de_tesis_participantes, tipo_participante, posicion, nombre_externo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: tipo_colaboracion_obra; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_colaboracion_obra (id_tipo_colaboracion_obra, nombre, activo, created_at, updated_at) FROM stdin;
P	Propia	S	2024-12-13	\N
N	Nacional	S	2024-12-13	\N
D	Desconocida	S	2024-12-13	\N
I	Internacional	S	2024-12-13	\N
\.


--
-- Data for Name: tipo_colaboracion_revista; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_colaboracion_revista (id_tipo_colaboracion_revista, nombre, activo, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: tipo_entidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_entidad (id_tipo_entidad, nombre, activo, created_at, updated_at) FROM stdin;
C	Centro	S	2024-12-13	\N
E	Escuela	S	2024-12-13	\N
F	Facultad	S	2024-12-13	\N
I	Instituto	S	2024-12-13	\N
O	Otros	S	2024-12-13	\N
\.


--
-- Data for Name: tipo_estimulo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_estimulo (id_tipo_estimulo, nombre, activo, created_at, updated_at) FROM stdin;
1	Cátedra especial	S	2024-12-13	\N
2	Estímulo especial	S	2024-12-13	\N
3	Estímulo por equivalencia	S	2024-12-13	\N
4	Honoris Causa	S	2024-12-13	\N
5	PASPA	S	2024-12-13	\N
6	PEPASIG	S	2024-12-13	\N
7	PRIDE	S	2024-12-13	\N
8	PUN	S	2024-12-13	\N
9	RDUNJA	S	2024-12-13	\N
10	RECCAT	S	2024-12-13	\N
11	SNCA	S	2024-12-13	\N
12	SNI	S	2024-12-13	\N
\.


--
-- Data for Name: tipo_institucion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_institucion (id_tipo_institucion, nombre, activo, created_at, updated_at) FROM stdin;
\.

--
-- Data for Name: tipo_participacion_proyecto; Type: TABLE DATA; Schema: public; Owner: postgres
--
-- COPY public.tipo_participacion_proyecto (id_tipo_participacion_proyecto, nombre, activo, created_at, updated_at) FROM stdin;
-- D	Responsable	S	2024-12-13	\N
-- CI	Corresponsable	S	2024-12-13	\N
-- RA	Responsable Asociado	S	2024-12-13	\N
-- \.
COPY public.tipo_participacion_proyecto (id_tipo_participacion_proyecto, nombre, activo, created_at, updated_at) FROM stdin;
C2	Corresponsable 2	S	2024-12-13	\N
C3	Corresponsable 3	S	2024-12-13	\N
C4	Corresponsable 4	S	2024-12-13	\N
C5	Corresponsable 5	S	2024-12-13	\N
C6	Corresponsable 6	S	2024-12-13	\N
CI	Corresponsable	S	2024-12-13	\N
D	Responsable	S	2024-12-13	\N
RA	Responsable Asociado	S	2024-12-13	\N
\.

--
-- Data for Name: tipo_proyecto; Type: TABLE DATA; Schema: public; Owner: postgres
--

-- COPY public.tipo_proyecto (id_tipo_proyecto, nombre, activo, created_at, updated_at) FROM stdin;
-- 4	Proyecto Interdisciplinario	S	2024-12-13	\N
-- 5	Proyecto de Investigación Aplicada o de Innovación Tecnológica	S	2024-12-13	\N
-- 6	Proyecto de Apoyo Complementario para Profesores e Investigadores de Reciente Contratación	S	2024-12-13	\N
-- 7	Proyecto de Investigación	S	2024-12-13	\N
-- 8	Proyecto de Grupo	S	2024-12-13	\N
-- 9	Proyecto de Obra Determinada	S	2024-12-13	\N
-- 10	Proyecto de Vinculación Investigación-Docencia en Temas Relevantes para México	S	2024-12-13	\N
-- 11	Iniciativa de Apoyo Complementario a la Realización de las Obras Determinadas (IACOD)	S	2024-12-13	\N
-- \.
COPY public.tipo_proyecto (nombre, activo, created_at, updated_at) FROM stdin;
Proyecto Interdisciplinario	S	2024-12-13	\N
Proyecto de Investigación Aplicada o de Innovación Tecnológica	S	2024-12-13	\N
Proyecto de Apoyo Complementario para Profesores e Investigadores de Reciente Contratación	S	2024-12-13	\N
Proyecto de Investigación	S	2024-12-13	\N
Proyecto de Grupo	S	2024-12-13	\N
Proyecto de Obra Determinada	S	2024-12-13	\N
Proyecto de Vinculación Investigación-Docencia en Temas Relevantes para México	S	2024-12-13	\N
Iniciativa de Apoyo Complementario a la Realización de las Obras Determinadas (IACOD)	S	2024-12-13	\N
Disciplinario	S	2026-03-13	\N
Interdisciplinario	S	2026-03-13	\N
Multidisciplinario	S	2026-03-13	\N
Transdisciplinario	S	2026-03-13	\N
\.

--
-- Data for Name: tipo_tesis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_tesis (id_tipo_tesis, nombre, activo, created_at, updated_at) FROM stdin;
TE	Tesis de Especialidad	S	2024-12-13	\N
TL	Tesis de Licenciatura	S	2024-12-13	\N
TM	Tesis de Maestría	S	2024-12-13	\N
TD	Tesis Doctoral	S	2024-12-13	\N
\.


--
-- Name: docencia_impartida_id_docencia_impartida_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.docencia_impartida_id_docencia_impartida_seq', 1, false);


--
-- Name: docencia_impartida_profesor_id_docencia_impartida_profesor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.docencia_impartida_profesor_id_docencia_impartida_profesor_seq', 1, false);


--
-- Name: entidad_id_entidad_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entidad_id_entidad_seq', 1, false);


--
-- Name: estado_tarea_carga_id_estado_carga_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estado_tarea_carga_id_estado_carga_seq', 8, true);


--
-- Name: estimulo_id_estimulo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estimulo_id_estimulo_seq', 1, false);


--
-- Name: estimulo_otorgado_id_estimulo_otorgado_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estimulo_otorgado_id_estimulo_otorgado_seq', 1, false);


--
-- Name: nombramiento_id_nombramiento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.nombramiento_id_nombramiento_seq', 1, false);


--
-- Name: patente_id_patente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patente_id_patente_seq', 1, false);


--
-- Name: patentes_clasificaciones_id_patentes_clasificaciones_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patentes_clasificaciones_id_patentes_clasificaciones_seq', 1, true);


--
-- Name: patentes_inventores_id_patentes_inventores_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patentes_inventores_id_patentes_inventores_seq', 1, false);


--
-- Name: persona_id_persona_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.persona_id_persona_seq', 1, false);


--
-- Name: personas_scopus_id_id_personas_scopus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personas_scopus_id_id_personas_scopus_id_seq', 1, false);


--
-- Name: programa_posgrados_id_programa_posgrados_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programa_posgrados_id_programa_posgrados_seq', 1, false);


--
-- Name: proyecto_id_proyecto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.proyecto_id_proyecto_seq', 1, false);


--
-- Name: proyecto_persona_id_proyecto_persona_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.proyecto_persona_id_proyecto_persona_seq', 1, false);


--
-- Name: public_obras_filiaciones_id_public_obras_filiaciones_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.public_obras_filiaciones_id_public_obras_filiaciones_seq', 1, false);


--
-- Name: publicacion_id_publicacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publicacion_id_publicacion_seq', 1, false);


--
-- Name: publicaciones_autores_id_publicaciones_autores_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publicaciones_autores_id_publicaciones_autores_seq', 1, false);


--
-- Name: publicaciones_fuentes_id_publicaciones_fuentes_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publicaciones_fuentes_id_publicaciones_fuentes_seq', 1, false);


--
-- Name: reportes_tecnicos_id_reportes_tecnicos_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reportes_tecnicos_id_reportes_tecnicos_seq', 1, false);


--
-- Name: tarea_carga_id_tarea_carga_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tarea_carga_id_tarea_carga_seq', 1, false);


--
-- Name: tesis1_id_tesis1_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tesis1_id_tesis1_seq', 1, false);


--
-- Name: tesis_participantes_id_tesis_participantes_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tesis_participantes_id_tesis_participantes_seq', 1, false);


--
-- Name: tipo_estimulo_id_tipo_estimulo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tipo_estimulo_id_tipo_estimulo_seq', 1, false);


--
-- Name: alcance alcance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alcance
    ADD CONSTRAINT alcance_pkey PRIMARY KEY (id_alcance);


--
-- Name: alcance_reportes_tecnicos alcance_reportes_tecnicos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alcance_reportes_tecnicos
    ADD CONSTRAINT alcance_reportes_tecnicos_pkey PRIMARY KEY (id_alcance_reportes_tecnicos);


--
-- Name: alumno alumno_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_pkey PRIMARY KEY (numero_cuenta_alumno);


--
-- Name: ambito ambito_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ambito
    ADD CONSTRAINT ambito_pkey PRIMARY KEY (id_ambito);


--
-- Name: area area_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.area
    ADD CONSTRAINT area_pkey PRIMARY KEY (id_area);


--
-- Name: calidad_de_publicaciones_autores calidad_de_publicaciones_autores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calidad_de_publicaciones_autores
    ADD CONSTRAINT calidad_de_publicaciones_autores_pkey PRIMARY KEY (id_calidad_de_publicaciones_autores);


--
-- Name: calidad_de_reportes_autores calidad_de_reportes_autores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calidad_de_reportes_autores
    ADD CONSTRAINT calidad_de_reportes_autores_pkey PRIMARY KEY (id_calidad_de_reportes_autores);


--
-- Name: calidad_de_tesis_participantes calidad_de_tesis_participantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calidad_de_tesis_participantes
    ADD CONSTRAINT calidad_de_tesis_participantes_pkey PRIMARY KEY (id_calidad_de_tesis_participantes);


--
-- Name: categoria_especifica categoria_especifica_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria_especifica
    ADD CONSTRAINT categoria_especifica_pkey PRIMARY KEY (id_categoria_especifica);


--
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id_categoria);


--
-- Name: clase clase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clase
    ADD CONSTRAINT clase_pkey PRIMARY KEY (id_clase);


--
-- Name: convocatoria_estimulos convocatoria_estimulos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.convocatoria_estimulos
    ADD CONSTRAINT convocatoria_estimulos_pkey PRIMARY KEY (id_convocatoria_estimulos);


--
-- Name: convocatoria_proyectos convocatoria_proyectos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.convocatoria_proyectos
    ADD CONSTRAINT convocatoria_proyectos_pkey PRIMARY KEY (id_convocatoria_proyectos);


--
-- Name: coordinacion coordinacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coordinacion
    ADD CONSTRAINT coordinacion_pkey PRIMARY KEY (id_coordinacion);


--
-- Name: dedicacion dedicacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dedicacion
    ADD CONSTRAINT dedicacion_pkey PRIMARY KEY (id_dedicacion);


--
-- Name: disciplina disciplina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disciplina
    ADD CONSTRAINT disciplina_pkey PRIMARY KEY (id_disciplina);


--
-- Name: docencia_impartida docencia_impartida_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida
    ADD CONSTRAINT docencia_impartida_pkey PRIMARY KEY (id_docencia_impartida);


--
-- Name: docencia_impartida_profesor docencia_impartida_profesor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida_profesor
    ADD CONSTRAINT docencia_impartida_profesor_pkey PRIMARY KEY (id_docencia_impartida_profesor);


--
-- Name: docencia_impartida docencia_impartida_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida
    ADD CONSTRAINT docencia_impartida_unique UNIQUE (id_asignatura_en_origen, codigo_grupo, codigo_asignatura, nombre_asignatura);


--
-- Name: entidad_destino entidad_destino_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entidad_destino
    ADD CONSTRAINT entidad_destino_pkey PRIMARY KEY (id_entidad_destino);


--
-- Name: entidad entidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entidad
    ADD CONSTRAINT entidad_pkey PRIMARY KEY (id_entidad);


--
-- Name: entidad_solicita entidad_solicita_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entidad_solicita
    ADD CONSTRAINT entidad_solicita_pkey PRIMARY KEY (id_entidad_solicita);


--
-- Name: especialidad especialidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.especialidad
    ADD CONSTRAINT especialidad_pkey PRIMARY KEY (id_especialidad);


--
-- Name: estado estado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado
    ADD CONSTRAINT estado_pkey PRIMARY KEY (id_estado);


--
-- Name: estado_tarea_carga estado_tarea_carga_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_tarea_carga
    ADD CONSTRAINT estado_tarea_carga_pk PRIMARY KEY (id_estado_carga);


--
-- Name: estimulo_otorgado estimulo_otorgado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo_otorgado
    ADD CONSTRAINT estimulo_otorgado_pkey PRIMARY KEY (id_estimulo_otorgado);


--
-- Name: estimulo estimulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_pkey PRIMARY KEY (id_estimulo);


--
-- Name: estudios_tutelados estudios_tutelados_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudios_tutelados
    ADD CONSTRAINT estudios_tutelados_pkey PRIMARY KEY (id_persona, numero_cuenta_alumno, clave_semestre_actual);


--
-- Name: etapa etapa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.etapa
    ADD CONSTRAINT etapa_pkey PRIMARY KEY (id_etapa);


--
-- Name: filiacion filiacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.filiacion
    ADD CONSTRAINT filiacion_pkey PRIMARY KEY (id_filiacion);


--
-- Name: fuente fuente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuente
    ADD CONSTRAINT fuente_pkey PRIMARY KEY (id_fuente);


--
-- Name: grado_academico grado_academico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grado_academico
    ADD CONSTRAINT grado_academico_pkey PRIMARY KEY (id_grado_academico);


--
-- Name: historial_grados_academicos historial_grados_academicos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_grados_academicos
    ADD CONSTRAINT historial_grados_academicos_pkey PRIMARY KEY (id_historial_grados_academicos);


--
-- Name: idioma idioma_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.idioma
    ADD CONSTRAINT idioma_pkey PRIMARY KEY (id_idioma);


--
-- Name: institucion institucion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.institucion
    ADD CONSTRAINT institucion_pkey PRIMARY KEY (id_institucion);


--
-- Name: naturaleza naturaleza_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.naturaleza
    ADD CONSTRAINT naturaleza_pkey PRIMARY KEY (id_naturaleza);


--
-- Name: nivel_titulacion nivel_titulacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nivel_titulacion
    ADD CONSTRAINT nivel_titulacion_pkey PRIMARY KEY (id_nivel_titulacion);


--
-- Name: nombramiento nombramiento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_pkey PRIMARY KEY (id_nombramiento);


--
-- Name: nombramiento nombramiento_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

-- ALTER TABLE ONLY public.nombramiento
--     ADD CONSTRAINT nombramiento_unique UNIQUE (id_persona, codigo_programatico, id_perfil, id_categoria, id_categoria_especifica, hora_semana, id_situacion_contractual, fecha_desde, fecha_hasta);

-- QUITAR LA LLAVE PRIMARIA CONSTRAINT
-- ALTER TABLE ONLY public.nombramiento
--     ADD CONSTRAINT nombramiento_unique UNIQUE (id_persona, codigo_programatico, id_perfil, id_categoria, id_categoria_especifica, hora_semana, id_situacion_contractual, fecha_desde);

--
-- Name: obra_tipo_medio obra_tipo_medio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.obra_tipo_medio
    ADD CONSTRAINT obra_tipo_medio_pkey PRIMARY KEY (id_obra_tipo_medio);


--
-- Name: pais pais_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pais
    ADD CONSTRAINT pais_pkey PRIMARY KEY (id_pais);


--
-- Name: patente_entidad patente_entidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patente_entidad
    ADD CONSTRAINT patente_entidad_pkey PRIMARY KEY (id_patente_entidad);


--
-- Name: patente patente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patente
    ADD CONSTRAINT patente_pkey PRIMARY KEY (id_patente);


--
-- Name: patente patente_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patente
    ADD CONSTRAINT patente_unique UNIQUE (numero_solicitud);


--
-- Name: patentes_clasificaciones patentes_clasificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_clasificaciones
    ADD CONSTRAINT patentes_clasificaciones_pkey PRIMARY KEY (id_patentes_clasificaciones);


--
-- Name: patentes_inventores patentes_inventores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_inventores
    ADD CONSTRAINT patentes_inventores_pkey PRIMARY KEY (id_patentes_inventores);


--
-- Name: perfil perfil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perfil
    ADD CONSTRAINT perfil_pkey PRIMARY KEY (id_perfil);


--
-- Name: persona persona_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT persona_pkey PRIMARY KEY (id_persona);


--
-- Name: persona persona_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT persona_unique UNIQUE (numero_empleado);


--
-- Name: personas_scopus_id personas_scopus_id_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personas_scopus_id
    ADD CONSTRAINT personas_scopus_id_pkey PRIMARY KEY (id_personas_scopus_id);


--
-- Name: procedencia procedencia_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.procedencia
    ADD CONSTRAINT procedencia_pkey PRIMARY KEY (id_procedencia);


--
-- Name: programa_posgrados programa_posgrados_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa_posgrados
    ADD CONSTRAINT programa_posgrados_pkey PRIMARY KEY (id_programa_posgrados);


--
-- Name: proyecto_persona proyecto_persona_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_persona
    ADD CONSTRAINT proyecto_persona_pkey PRIMARY KEY (id_proyecto_persona);


--
-- Name: proyecto proyecto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_pkey PRIMARY KEY (id_proyecto);


--
-- Name: public_obras_filiaciones public_obras_filiaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.public_obras_filiaciones
    ADD CONSTRAINT public_obras_filiaciones_pkey PRIMARY KEY (id_public_obras_filiaciones);


--
-- Name: publicacion publicacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_pkey PRIMARY KEY (id_publicacion);


--
-- Name: publicacion publicacion_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_unique UNIQUE (ref_obra);


--
-- Name: publicaciones_autores publicaciones_autores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_autores
    ADD CONSTRAINT publicaciones_autores_pkey PRIMARY KEY (id_publicaciones_autores);


--
-- Name: publicaciones_fuentes publicaciones_fuentes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_fuentes
    ADD CONSTRAINT publicaciones_fuentes_pkey PRIMARY KEY (id_publicaciones_fuentes);


--
-- Name: reportes_autores reportes_autores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_autores
    ADD CONSTRAINT reportes_autores_pkey PRIMARY KEY (id_reportes_autores);


--
-- Name: reportes_tecnicos reportes_tecnicos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_pkey PRIMARY KEY (id_reportes_tecnicos);


--
-- Name: revista_tipo_medio revista_tipo_medio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.revista_tipo_medio
    ADD CONSTRAINT revista_tipo_medio_pkey PRIMARY KEY (id_revista_tipo_medio);


--
-- Name: seccion seccion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seccion
    ADD CONSTRAINT seccion_pkey PRIMARY KEY (id_seccion);


--
-- Name: situacion_contractual situacion_contractual_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.situacion_contractual
    ADD CONSTRAINT situacion_contractual_pkey PRIMARY KEY (id_situacion_contractual);


--
-- Name: situacion situacion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.situacion
    ADD CONSTRAINT situacion_pkey PRIMARY KEY (id_situacion);


--
-- Name: tarea_carga tarea_carga_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarea_carga
    ADD CONSTRAINT tarea_carga_pk PRIMARY KEY (id_tarea_carga);


--
-- Name: tesis1 tesis1_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis1
    ADD CONSTRAINT tesis1_pkey PRIMARY KEY (id_tesis1);


--
-- Name: tesis_participantes tesis_participantes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis_participantes
    ADD CONSTRAINT tesis_participantes_pkey PRIMARY KEY (id_tesis_participantes);


--
-- Name: tipo_colaboracion_obra tipo_colaboracion_obra_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_colaboracion_obra
    ADD CONSTRAINT tipo_colaboracion_obra_pkey PRIMARY KEY (id_tipo_colaboracion_obra);


--
-- Name: tipo_colaboracion_revista tipo_colaboracion_revista_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_colaboracion_revista
    ADD CONSTRAINT tipo_colaboracion_revista_pkey PRIMARY KEY (id_tipo_colaboracion_revista);


--
-- Name: tipo_entidad tipo_entidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_entidad
    ADD CONSTRAINT tipo_entidad_pkey PRIMARY KEY (id_tipo_entidad);


--
-- Name: tipo_estimulo tipo_estimulo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_estimulo
    ADD CONSTRAINT tipo_estimulo_pkey PRIMARY KEY (id_tipo_estimulo);


--
-- Name: tipo_institucion tipo_institucion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_institucion
    ADD CONSTRAINT tipo_institucion_pkey PRIMARY KEY (id_tipo_institucion);


--
-- Name: tipo_participacion_proyecto tipo_participacion_proyecto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_participacion_proyecto
    ADD CONSTRAINT tipo_participacion_proyecto_pkey PRIMARY KEY (id_tipo_participacion_proyecto);


--
-- Name: tipo_proyecto tipo_proyecto_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_proyecto
    ADD CONSTRAINT tipo_proyecto_pkey PRIMARY KEY (id_tipo_proyecto);


--
-- Name: tipo_tesis tipo_tesis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_tesis
    ADD CONSTRAINT tipo_tesis_pkey PRIMARY KEY (id_tipo_tesis);


--
-- Name: estimulo_otorgado unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo_otorgado
    ADD CONSTRAINT "unique" UNIQUE (id_tipo_estimulo, codigo_estimulo_otorgado);


--
-- Name: docencia_impartida docencia_impartida_id_entidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida
    ADD CONSTRAINT docencia_impartida_id_entidad_fkey FOREIGN KEY (id_entidad) REFERENCES public.entidad(id_entidad) NOT VALID;


--
-- Name: docencia_impartida docencia_impartida_id_nivel_titulacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida
    ADD CONSTRAINT docencia_impartida_id_nivel_titulacion_fkey FOREIGN KEY (id_nivel_titulacion) REFERENCES public.nivel_titulacion(id_nivel_titulacion) NOT VALID;


--
-- Name: docencia_impartida docencia_impartida_id_programa_posgrados_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida
    ADD CONSTRAINT docencia_impartida_id_programa_posgrados_fkey FOREIGN KEY (id_programa_posgrados) REFERENCES public.programa_posgrados(id_programa_posgrados) NOT VALID;


--
-- Name: docencia_impartida_profesor docencia_impartida_profesor_id_docencia_impartida_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida_profesor
    ADD CONSTRAINT docencia_impartida_profesor_id_docencia_impartida_fkey FOREIGN KEY (id_docencia_impartida) REFERENCES public.docencia_impartida(id_docencia_impartida) NOT VALID;


--
-- Name: docencia_impartida_profesor docencia_impartida_profesor_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.docencia_impartida_profesor
    ADD CONSTRAINT docencia_impartida_profesor_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: entidad entidad_id_coordinacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entidad
    ADD CONSTRAINT entidad_id_coordinacion_fkey FOREIGN KEY (id_coordinacion) REFERENCES public.coordinacion(id_coordinacion) NOT VALID;


--
-- Name: entidad entidad_id_tipo_entidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entidad
    ADD CONSTRAINT entidad_id_tipo_entidad_fkey FOREIGN KEY (id_tipo_entidad) REFERENCES public.tipo_entidad(id_tipo_entidad) NOT VALID;


--
-- Name: estimulo estimulo_id_convocatoria_estimulos_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_id_convocatoria_estimulos_fkey FOREIGN KEY (id_convocatoria_estimulos) REFERENCES public.convocatoria_estimulos(id_convocatoria_estimulos) NOT VALID;


--
-- Name: estimulo estimulo_id_entidad_destino_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_id_entidad_destino_fkey FOREIGN KEY (id_entidad_destino) REFERENCES public.entidad_destino(id_entidad_destino) NOT VALID;


--
-- Name: estimulo estimulo_id_estimulo_otorgado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_id_estimulo_otorgado_fkey FOREIGN KEY (id_estimulo_otorgado) REFERENCES public.estimulo_otorgado(id_estimulo_otorgado) NOT VALID;


--
-- Name: estimulo estimulo_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.pais(id_pais) NOT VALID;


--
-- Name: estimulo estimulo_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo
    ADD CONSTRAINT estimulo_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;

ALTER TABLE ONLY public.estimulo ADD CONSTRAINT estimulo_id_gran_area_fkey FOREIGN KEY (id_gran_area) REFERENCES public.gran_area(id_gran_area) NOT VALID;
ALTER TABLE ONLY public.estimulo ADD CONSTRAINT estimulo_id_area_fkey FOREIGN KEY (id_area) REFERENCES public.area(id_area) NOT VALID;



--
-- Name: estimulo_otorgado estimulo_otorgado_id_tipo_estimulo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estimulo_otorgado
    ADD CONSTRAINT estimulo_otorgado_id_tipo_estimulo_fkey FOREIGN KEY (id_tipo_estimulo) REFERENCES public.tipo_estimulo(id_tipo_estimulo) NOT VALID;


--
-- Name: estudios_tutelados estudios_tutelados_id_nivel_titulacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudios_tutelados
    ADD CONSTRAINT estudios_tutelados_id_nivel_titulacion_fkey FOREIGN KEY (id_nivel_titulacion) REFERENCES public.nivel_titulacion(id_nivel_titulacion) NOT VALID;


--
-- Name: estudios_tutelados estudios_tutelados_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudios_tutelados
    ADD CONSTRAINT estudios_tutelados_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: estudios_tutelados estudios_tutelados_id_programa_posgrados_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudios_tutelados
    ADD CONSTRAINT estudios_tutelados_id_programa_posgrados_fkey FOREIGN KEY (id_programa_posgrados) REFERENCES public.programa_posgrados(id_programa_posgrados) NOT VALID;


--
-- Name: estudios_tutelados estudios_tutelados_numero_cuenta_alumno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estudios_tutelados
    ADD CONSTRAINT estudios_tutelados_numero_cuenta_alumno_fkey FOREIGN KEY (numero_cuenta_alumno) REFERENCES public.alumno(numero_cuenta_alumno) NOT VALID;


--
-- Name: filiacion filiacion_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.filiacion
    ADD CONSTRAINT filiacion_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.pais(id_pais) NOT VALID;


--
-- Name: historial_grados_academicos historial_grados_academicos_id_grado_academico_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_grados_academicos
    ADD CONSTRAINT historial_grados_academicos_id_grado_academico_fkey FOREIGN KEY (id_grado_academico) REFERENCES public.grado_academico(id_grado_academico) NOT VALID;


--
-- Name: historial_grados_academicos historial_grados_academicos_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_grados_academicos
    ADD CONSTRAINT historial_grados_academicos_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: institucion institucion_id_tipo_institucion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.institucion
    ADD CONSTRAINT institucion_id_tipo_institucion_fkey FOREIGN KEY (id_tipo_institucion) REFERENCES public.tipo_institucion(id_tipo_institucion) NOT VALID;


--
-- Name: nombramiento nombramiento_id_categoria_especifica_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_categoria_especifica_fkey FOREIGN KEY (id_categoria_especifica) REFERENCES public.categoria_especifica(id_categoria_especifica) NOT VALID;


--
-- Name: nombramiento nombramiento_id_categoria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_categoria_fkey FOREIGN KEY (id_categoria) REFERENCES public.categoria(id_categoria) NOT VALID;


--
-- Name: nombramiento nombramiento_id_dedicacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_dedicacion_fkey FOREIGN KEY (id_dedicacion) REFERENCES public.dedicacion(id_dedicacion) NOT VALID;


--
-- Name: nombramiento nombramiento_id_entidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_entidad_fkey FOREIGN KEY (id_entidad) REFERENCES public.entidad(id_entidad) NOT VALID;


--
-- Name: nombramiento nombramiento_id_perfil_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_perfil_fkey FOREIGN KEY (id_perfil) REFERENCES public.perfil(id_perfil) NOT VALID;


--
-- Name: nombramiento nombramiento_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: nombramiento nombramiento_id_situacion_contractual_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nombramiento
    ADD CONSTRAINT nombramiento_id_situacion_contractual_fkey FOREIGN KEY (id_situacion_contractual) REFERENCES public.situacion_contractual(id_situacion_contractual) NOT VALID;


--
-- Name: patente_entidad patente_entidad_id_patente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patente_entidad
    ADD CONSTRAINT patente_entidad_id_patente_fkey FOREIGN KEY (id_patente) REFERENCES public.patente(id_patente) NOT VALID;


--
-- Name: patentes_clasificaciones patentes_clasificaciones_id_clase_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_clasificaciones
    ADD CONSTRAINT patentes_clasificaciones_id_clase_fkey FOREIGN KEY (id_clase) REFERENCES public.clase(id_clase) NOT VALID;


--
-- Name: patentes_clasificaciones patentes_clasificaciones_id_patente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_clasificaciones
    ADD CONSTRAINT patentes_clasificaciones_id_patente_fkey FOREIGN KEY (id_patente) REFERENCES public.patente(id_patente) NOT VALID;


--
-- Name: patentes_clasificaciones patentes_clasificaciones_id_seccion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_clasificaciones
    ADD CONSTRAINT patentes_clasificaciones_id_seccion_fkey FOREIGN KEY (id_seccion) REFERENCES public.seccion(id_seccion) NOT VALID;


--
-- Name: patentes_inventores patentes_inventores_id_patente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_inventores
    ADD CONSTRAINT patentes_inventores_id_patente_fkey FOREIGN KEY (id_patente) REFERENCES public.patente(id_patente) NOT VALID;


--
-- Name: patentes_inventores patentes_inventores_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patentes_inventores
    ADD CONSTRAINT patentes_inventores_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: persona persona_id_grado_academico_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT persona_id_grado_academico_fkey FOREIGN KEY (id_grado_academico) REFERENCES public.grado_academico(id_grado_academico) NOT VALID;


--
-- Name: persona persona_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persona
    ADD CONSTRAINT persona_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.pais(id_pais) NOT VALID;


--
-- Name: personas_scopus_id personas_scopus_id_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personas_scopus_id
    ADD CONSTRAINT personas_scopus_id_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: proyecto proyecto_id_area_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_area_fkey FOREIGN KEY (id_area) REFERENCES public.area(id_area) NOT VALID;


--
-- Name: proyecto proyecto_id_convocatoria_proyectos_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_convocatoria_proyectos_fkey FOREIGN KEY (id_convocatoria_proyectos) REFERENCES public.convocatoria_proyectos(id_convocatoria_proyectos) NOT VALID;


--
-- Name: proyecto proyecto_id_disciplina_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_disciplina_fkey FOREIGN KEY (id_disciplina) REFERENCES public.disciplina(id_disciplina) NOT VALID;


--
-- Name: proyecto proyecto_id_especialidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_especialidad_fkey FOREIGN KEY (id_especialidad) REFERENCES public.especialidad(id_especialidad) NOT VALID;


--
-- Name: proyecto proyecto_id_etapa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_etapa_fkey FOREIGN KEY (id_etapa) REFERENCES public.etapa(id_etapa) NOT VALID;


--
-- Name: proyecto proyecto_id_procedencia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_procedencia_fkey FOREIGN KEY (id_procedencia) REFERENCES public.procedencia(id_procedencia) NOT VALID;


--
-- Name: proyecto proyecto_id_situacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_situacion_fkey FOREIGN KEY (id_situacion) REFERENCES public.situacion(id_situacion) NOT VALID;


--
-- Name: proyecto proyecto_id_tipo_proyecto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto
    ADD CONSTRAINT proyecto_id_tipo_proyecto_fkey FOREIGN KEY (id_tipo_proyecto) REFERENCES public.tipo_proyecto(id_tipo_proyecto) NOT VALID;


--
-- Name: proyecto_persona proyecto_persona_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_persona
    ADD CONSTRAINT proyecto_persona_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: proyecto_persona proyecto_persona_id_proyecto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_persona
    ADD CONSTRAINT proyecto_persona_id_proyecto_fkey FOREIGN KEY (id_proyecto) REFERENCES public.proyecto(id_proyecto) NOT VALID;


--
-- Name: proyecto_persona proyecto_persona_id_tipo_participacion_proyecto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proyecto_persona
    ADD CONSTRAINT proyecto_persona_id_tipo_participacion_proyecto_fkey FOREIGN KEY (id_tipo_participacion_proyecto) REFERENCES public.tipo_participacion_proyecto(id_tipo_participacion_proyecto) NOT VALID;


--
-- Name: public_obras_filiaciones public_obras_filiaciones_id_publicacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.public_obras_filiaciones
    ADD CONSTRAINT public_obras_filiaciones_id_publicacion_fkey FOREIGN KEY (id_publicacion) REFERENCES public.publicacion(id_publicacion) NOT VALID;


--
-- Name: publicacion publicacion_id_alcance_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_alcance_fkey FOREIGN KEY (id_alcance) REFERENCES public.alcance(id_alcance) NOT VALID;


--
-- Name: publicacion publicacion_id_ambito_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_ambito_fkey FOREIGN KEY (id_ambito) REFERENCES public.ambito(id_ambito) NOT VALID;


--
-- Name: publicacion publicacion_id_estado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_estado_fkey FOREIGN KEY (id_estado) REFERENCES public.estado(id_estado) NOT VALID;


--
-- Name: publicacion publicacion_id_idioma_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_idioma_fkey FOREIGN KEY (id_idioma) REFERENCES public.idioma(id_idioma) NOT VALID;


--
-- Name: publicacion publicacion_id_naturaleza_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_naturaleza_fkey FOREIGN KEY (id_naturaleza) REFERENCES public.naturaleza(id_naturaleza) NOT VALID;


--
-- Name: publicacion publicacion_id_obra_tipo_medio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_obra_tipo_medio_fkey FOREIGN KEY (id_obra_tipo_medio) REFERENCES public.obra_tipo_medio(id_obra_tipo_medio) NOT VALID;


--
-- Name: publicacion publicacion_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.pais(id_pais) NOT VALID;


--
-- Name: publicacion publicacion_id_revista_tipo_medio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_revista_tipo_medio_fkey FOREIGN KEY (id_revista_tipo_medio) REFERENCES public.revista_tipo_medio(id_revista_tipo_medio) NOT VALID;


--
-- Name: publicacion publicacion_id_tipo_colaboracion_obra_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_tipo_colaboracion_obra_fkey FOREIGN KEY (id_tipo_colaboracion_obra) REFERENCES public.tipo_colaboracion_obra(id_tipo_colaboracion_obra) NOT VALID;


--
-- Name: publicacion publicacion_id_tipo_colaboracion_revista_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicacion
    ADD CONSTRAINT publicacion_id_tipo_colaboracion_revista_fkey FOREIGN KEY (id_tipo_colaboracion_revista) REFERENCES public.tipo_colaboracion_revista(id_tipo_colaboracion_revista) NOT VALID;


--
-- Name: publicaciones_autores publicaciones_autores_id_calidad_de_publicaciones_autores_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_autores
    ADD CONSTRAINT publicaciones_autores_id_calidad_de_publicaciones_autores_fkey FOREIGN KEY (id_calidad_de_publicaciones_autores) REFERENCES public.calidad_de_publicaciones_autores(id_calidad_de_publicaciones_autores) NOT VALID;


--
-- Name: publicaciones_autores publicaciones_autores_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_autores
    ADD CONSTRAINT publicaciones_autores_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: publicaciones_autores publicaciones_autores_id_publicacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_autores
    ADD CONSTRAINT publicaciones_autores_id_publicacion_fkey FOREIGN KEY (id_publicacion) REFERENCES public.publicacion(id_publicacion) NOT VALID;


--
-- Name: publicaciones_fuentes publicaciones_fuentes_id_fuente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_fuentes
    ADD CONSTRAINT publicaciones_fuentes_id_fuente_fkey FOREIGN KEY (id_fuente) REFERENCES public.fuente(id_fuente) NOT VALID;


--
-- Name: publicaciones_fuentes publicaciones_fuentes_id_publicacion_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones_fuentes
    ADD CONSTRAINT publicaciones_fuentes_id_publicacion_fkey FOREIGN KEY (id_publicacion) REFERENCES public.publicacion(id_publicacion) NOT VALID;


--
-- Name: reportes_autores reportes_autores_id_calidad_de_reportes_autores_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_autores
    ADD CONSTRAINT reportes_autores_id_calidad_de_reportes_autores_fkey FOREIGN KEY (id_calidad_de_reportes_autores) REFERENCES public.calidad_de_reportes_autores(id_calidad_de_reportes_autores) NOT VALID;


--
-- Name: reportes_autores reportes_autores_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_autores
    ADD CONSTRAINT reportes_autores_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: reportes_autores reportes_autores_id_reportes_tecnicos_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_autores
    ADD CONSTRAINT reportes_autores_id_reportes_tecnicos_fkey FOREIGN KEY (id_reportes_tecnicos) REFERENCES public.reportes_tecnicos(id_reportes_tecnicos) NOT VALID;


--
-- Name: reportes_tecnicos reportes_tecnicos_id_alcance_reportes_tecnicos_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_id_alcance_reportes_tecnicos_fkey FOREIGN KEY (id_alcance_reportes_tecnicos) REFERENCES public.alcance_reportes_tecnicos(id_alcance_reportes_tecnicos) NOT VALID;


--
-- Name: reportes_tecnicos reportes_tecnicos_id_ambito_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_id_ambito_fkey FOREIGN KEY (id_ambito) REFERENCES public.ambito(id_ambito) NOT VALID;


--
-- Name: reportes_tecnicos reportes_tecnicos_id_entidad_solicita_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_id_entidad_solicita_fkey FOREIGN KEY (id_entidad_solicita) REFERENCES public.entidad_solicita(id_entidad_solicita) NOT VALID;


--
-- Name: reportes_tecnicos reportes_tecnicos_id_idioma_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_id_idioma_fkey FOREIGN KEY (id_idioma) REFERENCES public.idioma(id_idioma) NOT VALID;


--
-- Name: reportes_tecnicos reportes_tecnicos_id_naturaleza_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reportes_tecnicos
    ADD CONSTRAINT reportes_tecnicos_id_naturaleza_fkey FOREIGN KEY (id_naturaleza) REFERENCES public.naturaleza(id_naturaleza) NOT VALID;


--
-- Name: tarea_carga tarea_carga_estado_tarea_carga_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarea_carga
    ADD CONSTRAINT tarea_carga_estado_tarea_carga_fk FOREIGN KEY (id_estado_carga) REFERENCES public.estado_tarea_carga(id_estado_carga);


--
-- Name: tesis1 tesis1_id_entidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis1
    ADD CONSTRAINT tesis1_id_entidad_fkey FOREIGN KEY (id_entidad) REFERENCES public.entidad(id_entidad);


--
-- Name: tesis1 tesis1_id_pais_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis1
    ADD CONSTRAINT tesis1_id_pais_fkey FOREIGN KEY (id_pais) REFERENCES public.pais(id_pais) NOT VALID;


--
-- Name: tesis1 tesis1_id_tipo_tesis_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis1
    ADD CONSTRAINT tesis1_id_tipo_tesis_fkey FOREIGN KEY (id_tipo_tesis) REFERENCES public.tipo_tesis(id_tipo_tesis) NOT VALID;


--
-- Name: tesis_participantes tesis_participantes_id_calidad_de_tesis_participantes_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis_participantes
    ADD CONSTRAINT tesis_participantes_id_calidad_de_tesis_participantes_fkey FOREIGN KEY (id_calidad_de_tesis_participantes) REFERENCES public.calidad_de_tesis_participantes(id_calidad_de_tesis_participantes) NOT VALID;


--
-- Name: tesis_participantes tesis_participantes_id_persona_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis_participantes
    ADD CONSTRAINT tesis_participantes_id_persona_fkey FOREIGN KEY (id_persona) REFERENCES public.persona(id_persona) NOT VALID;


--
-- Name: tesis_participantes tesis_participantes_id_tesis1_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tesis_participantes
    ADD CONSTRAINT tesis_participantes_id_tesis1_fkey FOREIGN KEY (id_tesis1) REFERENCES public.tesis1(id_tesis1) NOT VALID;


--
-- PostgreSQL database dump complete
--


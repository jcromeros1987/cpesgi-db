 -- public.publicacion_indexada definition

-- Drop table

DROP TABLE IF EXISTS public.publicacion_indexada;
DROP TABLE IF EXISTS public.document_type;
DROP TABLE IF EXISTS public.historial_cargas;
DROP TABLE IF EXISTS public.publication_type;

CREATE TABLE public.publicacion_indexada (
	id_publicacion_indexada int4 GENERATED ALWAYS AS IDENTITY( INCREMENT BY 1 MINVALUE 1 MAXVALUE 2147483647 START 1 CACHE 1 NO CYCLE) NOT NULL, -- Identificador único de publicaciones indexadas
	id_idioma varchar(3) NULL, -- Identificador del idioma de la publicación usado por WoS y SCOPUS
	id_fuente_nacional varchar(3) NOT NULL, -- Identificador único de las fuentes nacionales.
	obra_isbn_ws varchar(500) NULL, -- Clave ISBN de los libros.
	revista_titulo varchar(255) NULL, -- Títulos de las revistas.
	titulo_ws varchar(900) NULL, -- Título de la obra/revista.
	fecha_publicacion_ws date NULL, -- Fecha de publicación de la obra/revista.
	pagina_inicial_ws int4 NULL, -- Número de la página inicial de la obra/revista.
	pagina_final_ws int4 NULL, -- Número de la página final de la obra/revista.
	ejemplar_volumen_ws varchar(25) NULL, -- Volumen del ejemplar de la obra/revista.
	doi_ws varchar(500) NULL, -- Identificador único y permanente para las publicacion_indexadaes electrónicas ya sean de obras o revistas.
	acceso_electronico_ws varchar(255) NULL, -- Acceso electrónico a la obra/revista.
	accession_number varchar(30) NULL, -- El WOSID relacionado a la obra/revistas.
	pubmedid_ws varchar(30) NULL, -- El PubMedID relacionado con las obras/revistas.
	revistaissn_ws varchar(500) NULL, -- Código único ISSN de las revistas.
	factor_impacto_jcr int4 NULL, -- Factor de impacto Jcr (Dato relacionado con la revista).
	cuartil_jcr int4 NULL, -- Cuartil jcr (Dato relacionado con la revista).
	decil_jcr int4 NULL, -- Decil jcr (Dato relacionado con la revista).
	categoria_jcr varchar(500) NULL, -- Categoría CJR (Dato relacionado con la revista).
	factor_impacto_sjr int4 NULL, -- Factor de impacto sir (Dato relacionado con la revista).
	cuartil_sjr int4 NULL, -- Cuartil sjr (Dato relacionado con la revista).
	decil_sjr int4 NULL, -- Decil sjr (Dato relacionado con la revista).
	categoria_sjr varchar(500) NULL, -- Categoría SJR (Dato relacionado con la revista).
	tipo varchar(1) NULL, -- Dato que indica si el registro está relacionado con una revista o una obra. Si es una obra, estará representado por "L"; para revista, será una "R".
	created_at date NOT NULL, -- Fecha y hora de creación del registro.
	updated_at date NULL, -- Fecha y hora de última modificación del registro.
	activo_ws bpchar(1) DEFAULT 'S'::bpchar NOT NULL, -- Es un borrado lógico para cada publicación.
	huella1_ws varchar(504) NULL, -- Firma digital para el filtro uno.
	huella2_ws varchar(525) NULL, -- Firma digital para el filtro dos.
	huella3_ws varchar(373) NULL, -- Firma digital para el filtro tres.
	id_historial_cargas int4 NULL, -- Identificador que relaciona la publicación con el historial de cargas.
	id_document_type int4 NULL, -- Identificador del tipo de documento, usado por WoS
	id_publication_type int4 NULL, -- Identificador del tipo de publicación, usado WoS y Scopus
	authors_ws text NULL, -- Autores del artículo
	book_authors_w text NULL, -- Autores del libro
	book_group_authors_w text NULL, -- Nombre del grupo al que pertenecen los autores del libro
	author_full_names_ws text NULL, -- Nombre completo de (los) autor (es)
	book_author_full_names_w text NULL, -- Nombre completo de los autores del libro
	group_authors_w varchar(68) NULL, -- Nombre del grupo de investigación
	source_title_ws varchar(255) NULL, -- Nombre de la publicación donde aparece el artículo
	book_series_title_ws text NULL, -- Título de la serie de libros
	book_series_subtitle_w text NULL, -- Subtítulo de la serie de libros
	conference_name_ws varchar(211) NULL, -- Título de la conferencia en la que participaron las ponencias publicadas
	conference_date_ws date NULL, -- Fecha en la que se llevó a cabo la Conferencia
	conference_location_ws varchar(33) NULL, -- Lugar en el que se llevó a cabo la Conferencia
	conference_sponsor_w text NULL, -- Financiadores de la conferencia
	conference_host_w text NULL, -- Organizador de la conferencia
	author_keywords_ws varchar(4650) NULL, -- Palabras clave proporcionadas por los autores
	index_keywords_ws varchar(3282) NULL, -- Palabras clave indexadas por WoS o Scopus
	abstract_ws varchar(7957) NULL, -- Resumen del artículo
	author_addresses_w text NULL, -- Direcciones de los autores
	affiliations_ws text NULL, -- Afiliaciones de los autores
	reprint_addresses_w varchar(902) NULL, -- Dirección de reimpresión
	email_addresses_ws varchar(687) NULL, -- Dirección de correo electrónico/correspondencia
	orcids_w varchar(8925) NULL, -- Identificador ORCID (ID de investigador y colaborador abierto)
	funding_orgs_w varchar(5744) NULL, -- Agencia de financiación y número de subvención
	funding_text_w text NULL, -- Texto donde se habla sobre la financiación
	cited_references_ws text NULL, -- Referencias citadas
	cited_reference_count_w int4 NULL, -- Recuento de referencias citadas
	times_cited_wos_core_w int4 NULL, -- Recuento de veces citado en la Web of Science Core Collection
	times_cited_all_databases_w int4 NULL, -- Recuento total de veces citado (todas las bases de datos de WoS)
	ciento_ochenta_day_usage_count_w int4 NULL, -- Recuento de uso en los últimos 180 días
	since_2013_usage_count_w int4 NULL, -- Recuento de uso acumulado desde 2013
	publisher_city_w varchar(255) NULL, -- Ciudad de la editorial
	publisher_address_w varchar(151) NULL, -- Dirección de la editorial
	eissn_w varchar(19) NULL, -- Número internacional normalizado electrónico de publicaciones periódicas (eISSN)
	journal_abbreviation_w varchar(30) NULL, -- Abreviatura de la revista o fuente
	abbreviated_source_title_ws varchar(93) NULL, -- Título abreviado de la fuente
	publication_date_w varchar(17) NULL, -- Fecha de publicación en formato original (ej: JUN, 2023-06-01)
	publication_year_ws int4 NULL, -- Año de publicación
	part_number_w varchar(11) NULL, -- Número de parte o sección del volumen (cuando aplica)
	supplement_w varchar(11) NULL, -- Suplemento de la publicación
	special_issue_w varchar(12) NULL, -- Número especial de la revista
	meeting_abstract_w varchar(20) NULL, -- Resumen de la reunión
	article_number_ws varchar(24) NULL, -- Número de artículo asignado por la revista
	early_access_date_w date NULL, -- Fecha de publicación anticipada (early access)
	number_of_pages_ws int4 NULL, -- Número total de páginas del artículo
	wos_categories_w varchar(216) NULL, -- Categorías temáticas de Web of Science
	web_of_science_index_w varchar(200) NULL, -- Índices en los que aparece (SCI, SSCI, AHCI, etc.)
	research_areas_w varchar(166) NULL, -- Áreas de investigación relacionadas
	ids_number_w varchar(15) NULL, -- Número identificador de entrega/documento en WoS
	open_access_ws varchar(134) NULL, -- Disponibilidad de acceso abierto del documento
	highly_cited_status_w varchar(11) NULL, -- Indicador de artículo altamente citado en WoS
	hot_paper_status_w varchar(11) NULL, -- Indicador de artículo destacado (Hot Paper)
	date_of_export_w varchar(50) NULL, -- Fecha de exportación en formato original (ej: JUN, 2023-06-01)
	authors_with_affiliations_s text NULL, -- Autores con sus afiliaciones completas
	molecular_sequence_numbers_s varchar(36) NULL, -- Números de secuencias moleculares asociados al documento
	chemicals_cas_s varchar(2484) NULL, -- Números de registro CAS de químicos mencionados
	tradenames_s text NULL, -- Nombres comerciales relacionados con la publicación
	manufacturers_s text NULL, -- Fabricantes mencionados en la publicación
	funding_details_s text NULL, -- Detalles de financiación (organismo, número de subvención, país)
	funding_texts_s text NULL, -- Texto relacionado con la financiación, tal como aparece en Scopus/WoS
	references_s varchar(60000) NULL, -- Referencias bibliográficas citadas en formato exportado
	sponsors_s varchar(32) NULL, -- Patrocinadores o entidades que apoyaron el trabajo
	conference_code_s varchar(16) NULL, -- Código identificador de la conferencia según Scopus/WoS
	publication_stage_s varchar(15) NULL, -- Etapa de publicación (por ejemplo: “final”, “in press”)
	coden_s varchar(15) NULL, -- Código CODEN de la revista o fuente
	source_s varchar(16) NULL, -- Fuente completa del registro (revista, libro, congreso)
	eid_s varchar(29) NULL, -- Identificador único de Scopus (EID)
	ut_w varchar(25) NULL, -- Identificador de la publicacion en WOS
	publisher_ws varchar(255) NULL, -- Editorial
	issue_ws varchar(20) NULL, -- Número de la revista en el que se publicó el artículo
	editors_ws text NULL, -- Editores del libro o número especial
	CONSTRAINT publicacion_indexada_pk PRIMARY KEY (id_publicacion_indexada)
);
COMMENT ON TABLE public.publicacion_indexada IS 'Tabla de publicaciones cuyo medio de publicación es una obra con ISBN y  publicaciones cuyo medio de publicación es una obra seriada (con ISSN)';

-- Column comments

COMMENT ON COLUMN public.publicacion_indexada.id_publicacion_indexada IS 'Identificador único de publicaciones indexadas';
COMMENT ON COLUMN public.publicacion_indexada.id_idioma IS 'Identificador del idioma de la publicación usado por WoS y SCOPUS';
COMMENT ON COLUMN public.publicacion_indexada.id_fuente_nacional IS 'Identificador único de las fuentes nacionales.';
COMMENT ON COLUMN public.publicacion_indexada.obra_isbn_ws IS 'Clave ISBN de los libros.';
COMMENT ON COLUMN public.publicacion_indexada.revista_titulo IS 'Títulos de las revistas.';
COMMENT ON COLUMN public.publicacion_indexada.titulo_ws IS 'Título de la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.fecha_publicacion_ws IS 'Fecha de publicación de la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.pagina_inicial_ws IS 'Número de la página inicial de la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.pagina_final_ws IS 'Número de la página final de la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.ejemplar_volumen_ws IS 'Volumen del ejemplar de la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.doi_ws IS 'Identificador único y permanente para las publicacion_indexadaes electrónicas ya sean de obras o revistas.';
COMMENT ON COLUMN public.publicacion_indexada.acceso_electronico_ws IS 'Acceso electrónico a la obra/revista.';
COMMENT ON COLUMN public.publicacion_indexada.accession_number IS 'El WOSID relacionado a la obra/revistas.';
COMMENT ON COLUMN public.publicacion_indexada.pubmedid_ws IS 'El PubMedID relacionado con las obras/revistas.';
COMMENT ON COLUMN public.publicacion_indexada.revistaissn_ws IS 'Código único ISSN de las revistas.';
COMMENT ON COLUMN public.publicacion_indexada.factor_impacto_jcr IS 'Factor de impacto Jcr (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.cuartil_jcr IS 'Cuartil jcr (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.decil_jcr IS 'Decil jcr (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.categoria_jcr IS 'Categoría CJR (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.factor_impacto_sjr IS 'Factor de impacto sir (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.cuartil_sjr IS 'Cuartil sjr (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.decil_sjr IS 'Decil sjr (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.categoria_sjr IS 'Categoría SJR (Dato relacionado con la revista).';
COMMENT ON COLUMN public.publicacion_indexada.tipo IS 'Dato que indica si el registro está relacionado con una revista o una obra. Si es una obra, estará representado por "L"; para revista, será una "R".';
COMMENT ON COLUMN public.publicacion_indexada.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.publicacion_indexada.updated_at IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN public.publicacion_indexada.activo_ws IS 'Es un borrado lógico para cada publicación.';
COMMENT ON COLUMN public.publicacion_indexada.huella1_ws IS 'Firma digital para el filtro uno.';
COMMENT ON COLUMN public.publicacion_indexada.huella2_ws IS 'Firma digital para el filtro dos.';
COMMENT ON COLUMN public.publicacion_indexada.huella3_ws IS 'Firma digital para el filtro tres.';
COMMENT ON COLUMN public.publicacion_indexada.id_historial_cargas IS 'Identificador que relaciona la publicación con el historial de cargas.';
COMMENT ON COLUMN public.publicacion_indexada.id_document_type IS 'Identificador del tipo de documento, usado por WoS';
COMMENT ON COLUMN public.publicacion_indexada.id_publication_type IS 'Identificador del tipo de publicación, usado WoS y Scopus';
COMMENT ON COLUMN public.publicacion_indexada.authors_ws IS 'Autores del artículo';
COMMENT ON COLUMN public.publicacion_indexada.book_authors_w IS 'Autores del libro';
COMMENT ON COLUMN public.publicacion_indexada.book_group_authors_w IS 'Nombre del grupo al que pertenecen los autores del libro';
COMMENT ON COLUMN public.publicacion_indexada.author_full_names_ws IS 'Nombre completo de (los) autor (es)';
COMMENT ON COLUMN public.publicacion_indexada.book_author_full_names_w IS 'Nombre completo de los autores del libro';
COMMENT ON COLUMN public.publicacion_indexada.group_authors_w IS 'Nombre del grupo de investigación';
COMMENT ON COLUMN public.publicacion_indexada.source_title_ws IS 'Nombre de la publicación donde aparece el artículo';
COMMENT ON COLUMN public.publicacion_indexada.book_series_title_ws IS 'Título de la serie de libros';
COMMENT ON COLUMN public.publicacion_indexada.book_series_subtitle_w IS 'Subtítulo de la serie de libros';
COMMENT ON COLUMN public.publicacion_indexada.conference_name_ws IS 'Título de la conferencia en la que participaron las ponencias publicadas';
COMMENT ON COLUMN public.publicacion_indexada.conference_date_ws IS 'Fecha en la que se llevó a cabo la Conferencia';
COMMENT ON COLUMN public.publicacion_indexada.conference_location_ws IS 'Lugar en el que se llevó a cabo la Conferencia';
COMMENT ON COLUMN public.publicacion_indexada.conference_sponsor_w IS 'Financiadores de la conferencia';
COMMENT ON COLUMN public.publicacion_indexada.conference_host_w IS 'Organizador de la conferencia';
COMMENT ON COLUMN public.publicacion_indexada.author_keywords_ws IS 'Palabras clave proporcionadas por los autores';
COMMENT ON COLUMN public.publicacion_indexada.index_keywords_ws IS 'Palabras clave indexadas por WoS o Scopus';
COMMENT ON COLUMN public.publicacion_indexada.abstract_ws IS 'Resumen del artículo';
COMMENT ON COLUMN public.publicacion_indexada.author_addresses_w IS 'Direcciones de los autores';
COMMENT ON COLUMN public.publicacion_indexada.affiliations_ws IS 'Afiliaciones de los autores';
COMMENT ON COLUMN public.publicacion_indexada.reprint_addresses_w IS 'Dirección de reimpresión';
COMMENT ON COLUMN public.publicacion_indexada.email_addresses_ws IS 'Dirección de correo electrónico/correspondencia';
COMMENT ON COLUMN public.publicacion_indexada.orcids_w IS 'Identificador ORCID (ID de investigador y colaborador abierto)';
COMMENT ON COLUMN public.publicacion_indexada.funding_orgs_w IS 'Agencia de financiación y número de subvención';
COMMENT ON COLUMN public.publicacion_indexada.funding_text_w IS 'Texto donde se habla sobre la financiación';
COMMENT ON COLUMN public.publicacion_indexada.cited_references_ws IS 'Referencias citadas';
COMMENT ON COLUMN public.publicacion_indexada.cited_reference_count_w IS 'Recuento de referencias citadas';
COMMENT ON COLUMN public.publicacion_indexada.times_cited_wos_core_w IS 'Recuento de veces citado en la Web of Science Core Collection';
COMMENT ON COLUMN public.publicacion_indexada.times_cited_all_databases_w IS 'Recuento total de veces citado (todas las bases de datos de WoS)';
COMMENT ON COLUMN public.publicacion_indexada.ciento_ochenta_day_usage_count_w IS 'Recuento de uso en los últimos 180 días';
COMMENT ON COLUMN public.publicacion_indexada.since_2013_usage_count_w IS 'Recuento de uso acumulado desde 2013';
COMMENT ON COLUMN public.publicacion_indexada.publisher_city_w IS 'Ciudad de la editorial';
COMMENT ON COLUMN public.publicacion_indexada.publisher_address_w IS 'Dirección de la editorial';
COMMENT ON COLUMN public.publicacion_indexada.eissn_w IS 'Número internacional normalizado electrónico de publicaciones periódicas (eISSN)';
COMMENT ON COLUMN public.publicacion_indexada.journal_abbreviation_w IS 'Abreviatura de la revista o fuente';
COMMENT ON COLUMN public.publicacion_indexada.abbreviated_source_title_ws IS 'Título abreviado de la fuente';
COMMENT ON COLUMN public.publicacion_indexada.publication_date_w IS 'Fecha de publicación en formato original (ej: JUN, 2023-06-01)';
COMMENT ON COLUMN public.publicacion_indexada.publication_year_ws IS 'Año de publicación';
COMMENT ON COLUMN public.publicacion_indexada.part_number_w IS 'Número de parte o sección del volumen (cuando aplica)';
COMMENT ON COLUMN public.publicacion_indexada.supplement_w IS 'Suplemento de la publicación';
COMMENT ON COLUMN public.publicacion_indexada.special_issue_w IS 'Número especial de la revista';
COMMENT ON COLUMN public.publicacion_indexada.meeting_abstract_w IS 'Resumen de la reunión';
COMMENT ON COLUMN public.publicacion_indexada.article_number_ws IS 'Número de artículo asignado por la revista';
COMMENT ON COLUMN public.publicacion_indexada.early_access_date_w IS 'Fecha de publicación anticipada (early access)';
COMMENT ON COLUMN public.publicacion_indexada.number_of_pages_ws IS 'Número total de páginas del artículo';
COMMENT ON COLUMN public.publicacion_indexada.wos_categories_w IS 'Categorías temáticas de Web of Science';
COMMENT ON COLUMN public.publicacion_indexada.web_of_science_index_w IS 'Índices en los que aparece (SCI, SSCI, AHCI, etc.)';
COMMENT ON COLUMN public.publicacion_indexada.research_areas_w IS 'Áreas de investigación relacionadas';
COMMENT ON COLUMN public.publicacion_indexada.ids_number_w IS 'Número identificador de entrega/documento en WoS';
COMMENT ON COLUMN public.publicacion_indexada.open_access_ws IS 'Disponibilidad de acceso abierto del documento';
COMMENT ON COLUMN public.publicacion_indexada.highly_cited_status_w IS 'Indicador de artículo altamente citado en WoS';
COMMENT ON COLUMN public.publicacion_indexada.hot_paper_status_w IS 'Indicador de artículo destacado (Hot Paper)';
COMMENT ON COLUMN public.publicacion_indexada.date_of_export_w IS 'Fecha de exportación en formato original (ej: JUN, 2023-06-01)';
COMMENT ON COLUMN public.publicacion_indexada.authors_with_affiliations_s IS 'Autores con sus afiliaciones completas';
COMMENT ON COLUMN public.publicacion_indexada.molecular_sequence_numbers_s IS 'Números de secuencias moleculares asociados al documento';
COMMENT ON COLUMN public.publicacion_indexada.chemicals_cas_s IS 'Números de registro CAS de químicos mencionados';
COMMENT ON COLUMN public.publicacion_indexada.tradenames_s IS 'Nombres comerciales relacionados con la publicación';
COMMENT ON COLUMN public.publicacion_indexada.manufacturers_s IS 'Fabricantes mencionados en la publicación';
COMMENT ON COLUMN public.publicacion_indexada.funding_details_s IS 'Detalles de financiación (organismo, número de subvención, país)';
COMMENT ON COLUMN public.publicacion_indexada.funding_texts_s IS 'Texto relacionado con la financiación, tal como aparece en Scopus/WoS';
COMMENT ON COLUMN public.publicacion_indexada.references_s IS 'Referencias bibliográficas citadas en formato exportado';
COMMENT ON COLUMN public.publicacion_indexada.sponsors_s IS 'Patrocinadores o entidades que apoyaron el trabajo';
COMMENT ON COLUMN public.publicacion_indexada.conference_code_s IS 'Código identificador de la conferencia según Scopus/WoS';
COMMENT ON COLUMN public.publicacion_indexada.publication_stage_s IS 'Etapa de publicación (por ejemplo: “final”, “in press”)';
COMMENT ON COLUMN public.publicacion_indexada.coden_s IS 'Código CODEN de la revista o fuente';
COMMENT ON COLUMN public.publicacion_indexada.source_s IS 'Fuente completa del registro (revista, libro, congreso)';
COMMENT ON COLUMN public.publicacion_indexada.eid_s IS 'Identificador único de Scopus (EID)';
COMMENT ON COLUMN public.publicacion_indexada.ut_w IS 'Identificador de la publicacion en WOS';
COMMENT ON COLUMN public.publicacion_indexada.publisher_ws IS 'Editorial';
COMMENT ON COLUMN public.publicacion_indexada.issue_ws IS 'Número de la revista en el que se publicó el artículo';
COMMENT ON COLUMN public.publicacion_indexada.editors_ws IS 'Editores del libro o número especial';

-- Permissions

--ALTER TABLE public.publicacion_indexada OWNER TO postgres;
--GRANT ALL ON TABLE public.publicacion_indexada TO postgres;


-- public.publicacion_indexada foreign keys



-- public.document_type definition

-- Drop table

-- DROP TABLE IF EXISTS public.document_type;

CREATE TABLE public.document_type (
	id_document_type int4 GENERATED ALWAYS AS IDENTITY( INCREMENT BY 1 MINVALUE 1 MAXVALUE 2147483647 START 1 CACHE 1 NO CYCLE) NOT NULL, -- Identificador del tipo de publicación usado por WoS y SCOPUS
	nombre varchar(255) NULL, -- Nombre del tipo de documento
	activo varchar(1) NULL, -- Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".
	created_at date NULL, -- Fecha y hora de creación del registro.
	updated_at date NULL, -- Fecha y hora de última modificación del registro.
	CONSTRAINT pk_document_type PRIMARY KEY (id_document_type)
);

-- Column comments

COMMENT ON COLUMN public.document_type.id_document_type IS 'Identificador del tipo de publicación usado por WoS y SCOPUS';
COMMENT ON COLUMN public.document_type.nombre IS 'Nombre del tipo de documento';
COMMENT ON COLUMN public.document_type.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';
COMMENT ON COLUMN public.document_type.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.document_type.updated_at IS 'Fecha y hora de última modificación del registro.';

-- Permissions

-- ALTER TABLE public.document_type OWNER TO postgres;
-- GRANT ALL ON TABLE public.document_type TO postgres;

-- public.usuario definition

-- Drop table

-- DROP TABLE public.usuario;

CREATE TABLE public.usuario (
	id_usuario bigserial NOT NULL, -- Identificador del usuario, por ejemplo: 10.
	nombre varchar(255) NOT NULL, -- Nombre del usuario, por ejemplo: Juan.
	primer_apellido varchar(255) NOT NULL, -- Primer apellido del usuario, por ejemplo: López.
	segundo_apellido varchar(255) NULL, -- Segundo apellido del usuario, por ejemplo: Pérez.
	activo bpchar(1) DEFAULT 'S'::bpchar NOT NULL, -- Indica si el usuario se encuentra activo = T, inactivo = F.
	email varchar(255) NOT NULL, -- Correo electrónico del usuario, por ejemplo: usuario_prueba@unam.mx.
	curp varchar(255) NULL, -- CURP del usuario.
	numero_cuenta varchar(255) NULL, -- Número de cuenta del alumno.
	numero_trabajador varchar(255) NULL, -- Número de trabajador.
	email_verified_at timestamp(0) NULL, -- Campo usado por laravel para verificar el email.
	"password" varchar(255) NOT NULL, -- Password cifrado del usuario.
	remember_token varchar(100) NULL, -- Campo usado por laravel para saber si debe recordar el token.
	created_at timestamp(0) NOT NULL, -- Fecha y hora de creación del registro.
	updated_at timestamp(0) NULL, -- Fecha y hora de última modificación del registro.
	CONSTRAINT usuario_curp_unique UNIQUE (curp),
	CONSTRAINT usuario_email_unique UNIQUE (email),
	CONSTRAINT usuario_numero_cuenta_unique UNIQUE (numero_cuenta),
	CONSTRAINT usuario_numero_trabajador_unique UNIQUE (numero_trabajador),
	CONSTRAINT usuario_pkey PRIMARY KEY (id_usuario)
);
COMMENT ON TABLE public.usuario IS 'Registro de usuarios del sistema.';

-- Column comments

COMMENT ON COLUMN public.usuario.id_usuario IS 'Identificador del usuario, por ejemplo: 10.';
COMMENT ON COLUMN public.usuario.nombre IS 'Nombre del usuario, por ejemplo: Juan.';
COMMENT ON COLUMN public.usuario.primer_apellido IS 'Primer apellido del usuario, por ejemplo: López.';
COMMENT ON COLUMN public.usuario.segundo_apellido IS 'Segundo apellido del usuario, por ejemplo: Pérez.';
COMMENT ON COLUMN public.usuario.activo IS 'Indica si el usuario se encuentra activo = T, inactivo = F.';
COMMENT ON COLUMN public.usuario.email IS 'Correo electrónico del usuario, por ejemplo: usuario_prueba@unam.mx.';
COMMENT ON COLUMN public.usuario.curp IS 'CURP del usuario.';
COMMENT ON COLUMN public.usuario.numero_cuenta IS 'Número de cuenta del alumno.';
COMMENT ON COLUMN public.usuario.numero_trabajador IS 'Número de trabajador.';
COMMENT ON COLUMN public.usuario.email_verified_at IS 'Campo usado por laravel para verificar el email.';
COMMENT ON COLUMN public.usuario."password" IS 'Password cifrado del usuario.';
COMMENT ON COLUMN public.usuario.remember_token IS 'Campo usado por laravel para saber si debe recordar el token.';
COMMENT ON COLUMN public.usuario.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.usuario.updated_at IS 'Fecha y hora de última modificación del registro.';

-- Permissions

-- ALTER TABLE public.usuario OWNER TO postgres;
-- GRANT ALL ON TABLE public.usuario TO postgres;


-- public.historial_cargas definition

-- Drop table

-- DROP TABLE public.historial_cargas;

CREATE TABLE public.historial_cargas (
	id_historial_cargas int4 GENERATED ALWAYS AS IDENTITY( INCREMENT BY 1 MINVALUE 1 MAXVALUE 2147483647 START 1 CACHE 1 NO CYCLE) NOT NULL, -- Identificador único del historial de cargas.
	id_usuario int4 NOT NULL, -- Identificador del tipo de documento, usado por WoS
	nombre_archivo varchar(255) NOT NULL, -- Nombre del archivo.
	total_registros int4 NOT NULL, -- Nombre del tipo de documento
	nuevos int4 NOT NULL, -- Dato que indica el número de registros que fueron marcados como publicaciones nuevas.
	duplicados int4 NOT NULL, -- Dato que indica el número de registros que fueron marcados como publicaciones duplicadas.
	complemento int4 NOT NULL, -- Dato que indica el número de registros que fueron marcados como publicaciones complemento.
	laboratorio int4 NOT NULL, -- Dato que indica el número de registros que fueron marcados como publicaciones laboratorio.
	created_at timestamp NOT NULL, -- Fecha y hora de creación del registro.
	updated_at timestamp NULL, -- Fecha y hora de última modificación del registro.
	repetidos int4 DEFAULT 0 NOT NULL, -- Número de registros repetidos en el mismo archivo que no fueron procesados.
	CONSTRAINT historial_cargas_pkey PRIMARY KEY (id_historial_cargas)
);
COMMENT ON TABLE public.historial_cargas IS 'Tabla que almacena el historial de cargas de archivos.';

-- Column comments

COMMENT ON COLUMN public.historial_cargas.id_historial_cargas IS 'Identificador único del historial de cargas.';
COMMENT ON COLUMN public.historial_cargas.id_usuario IS 'Identificador del tipo de documento, usado por WoS';
COMMENT ON COLUMN public.historial_cargas.nombre_archivo IS 'Nombre del archivo.';
COMMENT ON COLUMN public.historial_cargas.total_registros IS 'Nombre del tipo de documento';
COMMENT ON COLUMN public.historial_cargas.nuevos IS 'Dato que indica el número de registros que fueron marcados como publicaciones nuevas.';
COMMENT ON COLUMN public.historial_cargas.duplicados IS 'Dato que indica el número de registros que fueron marcados como publicaciones duplicadas.';
COMMENT ON COLUMN public.historial_cargas.complemento IS 'Dato que indica el número de registros que fueron marcados como publicaciones complemento.';
COMMENT ON COLUMN public.historial_cargas.laboratorio IS 'Dato que indica el número de registros que fueron marcados como publicaciones laboratorio.';
COMMENT ON COLUMN public.historial_cargas.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.historial_cargas.updated_at IS 'Fecha y hora de última modificación del registro.';
COMMENT ON COLUMN public.historial_cargas.repetidos IS 'Número de registros repetidos en el mismo archivo que no fueron procesados.';

-- Permissions

-- ALTER TABLE public.historial_cargas OWNER TO postgres;
-- GRANT ALL ON TABLE public.historial_cargas TO postgres;


-- public.historial_cargas foreign keys

ALTER TABLE public.historial_cargas ADD CONSTRAINT historial_cargas_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


-- public.publication_type definition

-- Drop table

-- DROP TABLE public.publication_type;

CREATE TABLE public.publication_type (
	id_publication_type int4 GENERATED ALWAYS AS IDENTITY( INCREMENT BY 1 MINVALUE 1 MAXVALUE 2147483647 START 1 CACHE 1 NO CYCLE) NOT NULL, -- Identificador del tipo de publicación usado por WoS
	codigo bpchar(1) NULL, -- Código del publication_type.
	nombre varchar(255) NULL, -- Nombre del tipo de publicación
	activo varchar(1) NULL, -- Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".
	created_at date NULL, -- Fecha y hora de creación del registro.
	updated_at date NULL, -- Fecha y hora de última modificación del registro.
	CONSTRAINT pk_publication_type PRIMARY KEY (id_publication_type)
);
COMMENT ON TABLE public.publication_type IS 'Catálogo de tipos de publicación.';

-- Column comments

COMMENT ON COLUMN public.publication_type.id_publication_type IS 'Identificador del tipo de publicación usado por WoS';
COMMENT ON COLUMN public.publication_type.codigo IS 'Código del publication_type.';
COMMENT ON COLUMN public.publication_type.nombre IS 'Nombre del tipo de publicación';
COMMENT ON COLUMN public.publication_type.activo IS 'Dato que indica si el registro del catálogo está activo, representado por "S" para "sí" y "N" para "no".';
COMMENT ON COLUMN public.publication_type.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.publication_type.updated_at IS 'Fecha y hora de última modificación del registro.';

-- Permissions

-- ALTER TABLE public.publication_type OWNER TO postgres;
-- GRANT ALL ON TABLE public.publication_type TO postgres;


COPY public.document_type (nombre, activo, created_at, updated_at) FROM stdin;
Article	S	2024-12-13	\N
Review Article	S	2024-12-13	\N
Proceedings Paper	S	2024-12-13	\N
Book Chapter	S	2024-12-13	\N
Data Paper	S	2024-12-13	\N
Meeting Abstract	S	2024-12-13	\N
Letter	S	2024-12-13	\N
Correction	S	2024-12-13	\N
Libro	S	2024-12-13	\N
\.

COPY public.publication_type (codigo, nombre, activo, created_at, updated_at) FROM stdin;
J	Journal	S	2024-12-13	\N
C	Conference Publication	S	2024-12-13	\N
B	Book Chapter	S	2024-12-13	\N
P	Preprint	S	2024-12-13	\N
\.

ALTER TABLE public.publicacion_indexada ADD CONSTRAINT publicacion_indexada_id_document_type_fkey FOREIGN KEY (id_document_type) REFERENCES public.document_type(id_document_type);
--ALTER TABLE public.publicacion_indexada ADD CONSTRAINT publicacion_indexada_id_fuente_nacional_fkey FOREIGN KEY (id_fuente_nacional) REFERENCES public.fuente_nacional(id_fuente_nacional);
ALTER TABLE public.publicacion_indexada ADD CONSTRAINT publicacion_indexada_id_historial_cargas_fkey FOREIGN KEY (id_historial_cargas) REFERENCES public.historial_cargas(id_historial_cargas);
ALTER TABLE public.publicacion_indexada ADD CONSTRAINT publicacion_indexada_id_idioma_fkey FOREIGN KEY (id_idioma) REFERENCES public.idioma(id_idioma);
ALTER TABLE public.publicacion_indexada ADD CONSTRAINT publicacion_indexada_id_publication_type_fkey FOREIGN KEY (id_publication_type) REFERENCES public.publication_type(id_publication_type);
DROP DATABASE IF EXISTS bd_saiba;
CREATE DATABASE bd_saiba;
USE bd_saiba;

CREATE TABLE programas (
	id_programa INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nombre_programa VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE modalidades (
	id_modalidad INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	tipo_modalidad VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE fichas (
	id_ficha INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	numero_ficha VARCHAR(45) NOT NULL
);

CREATE TABLE jornadas (
	id_jornada INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	tipo_jornada VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE  tipos_documentos(
	id_tipo_documento INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	tipo_documento VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE contactos_aprendices(
	id_contacto_aprendiz INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	telefono_aprendiz VARCHAR(20),
	correo_personal_aprendiz VARCHAR(100),
	primer_nombre_acudiente VARCHAR(45),
	segundo_nombre_acudiente VARCHAR(45),
	primer_apellido_acudiente VARCHAR(45),
	segundo_apellido_acudiente VARCHAR(45),
	telefono_acudiente VARCHAR(20),
	correo_personal_acudiente VARCHAR(100)
);

CREATE TABLE aprendices(
	id_aprendiz INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	numero_documento VARCHAR(45) NOT NULL UNIQUE,
	primer_nombre VARCHAR(45) NOT NULL,
	segundo_nombre VARCHAR(45),
	primer_apellido VARCHAR(45) NOT NULL,
	segundo_apellido VARCHAR(45),
	primer_nombre_instructor_tecnico VARCHAR(45),
	primer_apellido_instructor_tecnico VARCHAR(45),
	jornada INT NOT NULL,
	programa INT NOT NULL,
	modalidad INT NOT NULL,
	ficha INT NOT NULL,
	tipo_documento INT NOT NULL,
	contacto_aprendiz INT NOT NULL,
    
	CONSTRAINT fk_jornadas
		FOREIGN KEY(jornada)
        REFERENCES jornadas(id_jornada),
        
	CONSTRAINT fk_programas
		FOREIGN KEY(programa)
        REFERENCES programas(id_programa),
        
	CONSTRAINT fk_modalidades
		FOREIGN KEY(modalidad)
        REFERENCES modalidades(id_modalidad),
        
	CONSTRAINT fk_fichas
		FOREIGN KEY(ficha)
        REFERENCES fichas(id_ficha),
        
	CONSTRAINT fk_documentos_tipos
		FOREIGN KEY(tipo_documento)
        REFERENCES tipos_documentos(id_tipo_documento),
        
	CONSTRAINT fk_aprendices_contactos
		FOREIGN KEY(contacto_aprendiz)
		REFERENCES contactos_aprendices(id_contacto_aprendiz)
);

CREATE TABLE cargos_profesionales(
	id_cargo_profesional INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	cargo VARCHAR(45)
);

CREATE TABLE profesionales(
	id_profesional INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	correo_sena VARCHAR(45) NOT NULL UNIQUE,
	primer_nombre VARCHAR(45) NOT NULL,
	segundo_nombre VARCHAR(45),
	primer_apellido VARCHAR(45) NOT NULL,
	segundo_apellido VARCHAR(45),
	cargo INT NOT NULL,
    
	CONSTRAINT fk_profesionales_cargos
		FOREIGN KEY (cargo)
        REFERENCES cargos_profesionales(id_cargo_profesional)
);

CREATE TABLE sedes(
	id_sede INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre_sede VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE estados_citas(
id_estado_cita INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
estado_cita VARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE motivos_citas(
	id_motivo_cita INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	tipo_motivo_cita VARCHAR(45)
);

CREATE TABLE citas(
	id_cita INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	fecha_hora_agendamiento DATETIME NOT NULL,
	fecha_hora_programada DATETIME NOT NULL,
	fecha_hora_inicio DATETIME,
	fecha_hora_fin DATETIME,
	aprendiz INT NULL,
	profesional INT NOT NULL,
	estado_cita INT NOT NULL,
	sede INT NOT NULL,
	motivo_cita INT NOT NULL,
	
    CONSTRAINT fk_aprendices
		FOREIGN KEY(aprendiz)
        REFERENCES aprendices(id_aprendiz),
        
	CONSTRAINT fk_profesionales
		FOREIGN KEY(profesional)
        REFERENCES profesionales(id_profesional),
        
	CONSTRAINT fk_citas_estados
		FOREIGN KEY(estado_cita)
        REFERENCES estados_citas(id_estado_cita),
        
	CONSTRAINT fk_sedes
		FOREIGN KEY(sede)
        REFERENCES sedes(id_sede),
	
    CONSTRAINT citas_motivos
		FOREIGN KEY(motivo_cita)
        REFERENCES motivos_citas(id_motivo_cita)
);
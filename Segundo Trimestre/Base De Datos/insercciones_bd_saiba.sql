SET foreign_key_checks = 0;
SET autocommit = 0;
USE bd_saiba;

--Las siguientes sentencias "TRUNCATE",
-- es para vaciar o limpiar las tablas mencionadas
TRUNCATE programas;
TRUNCATE modalidades;
TRUNCATE fichas;
TRUNCATE jornadas;
TRUNCATE tipos_documentos;
TRUNCATE contactos_aprendices;
TRUNCATE aprendices;
TRUNCATE cargos_profesionales;
TRUNCATE profesionales;
TRUNCATE sedes;
TRUNCATE estados_citas;
TRUNCATE motivos_citas;
TRUNCATE citas;

-- Las siguientes sentencias "INSER INTO",
-- son para insertar datos en las tablas de la base de datos
INSERT INTO programas(nombre_programa)
    VALUES
        ('Análisis y desarrollo de software'),
        ('Diseño gráfico'),
        ('programación de software');

INSERT INTO modalidades(tipo_modalidad)
    VALUES
        ('Virtual'),
        ('Presencial'),
        ('a distancia');
    
INSERT INTO fichas(numero_ficha)
    VALUES
        ('3534470'),
        ('3534471'),
        ('3534472');

INSERT INTO jornadas(tipo_jornada)
    VALUES
        ('Mañana'),
        ('Tarde'),
        ('Noche'),
        ('Madrugada'),
        ('Fines de semana');

INSERT INTO tipos_documentos(tipo_documento)
    VALUES
        ('Cédula De Ciudadanía'),
        ('Tarjeta De Identidad'),
        ('Cédula De Extranjería'),
        ('Permiso Para Trabajar');

INSERT INTO contactos_aprendices(
    telefono_aprendiz,
    correo_personal_aprendiz,
    primer_nombre_acudiente,
    segundo_nombre_acudiente,
    primer_apellido_acudiente,
    segundo_apellido_acudiente,
    telefono_acudiente,
    correo_personal_acudiente)
        VALUES
            (NULL,
            NULL,
            'Fulanito',
            'Andrés',
            'Pérez',
            'García',
            '3001234561',
            'fulanito@perez.com'),

            (NULL,
            NULL,
            'Juanito',
            NULL,
            'Orozco',
            NULL,
            '3001234562',
            'juanito@orozco.com'),

            (NULL,
            NULL,
            'Penelope',
            'María',
            'Mendoza',
            NULL,
            '3001234563',
            'penelope@mendoza.com'),

            ('3001234564',
            'pancracio@lopez.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL);

INSERT INTO aprendices(
    numero_documento,
    primer_nombre,
    segundo_nombre,
    primer_apellido,
    segundo_apellido,
    primer_nombre_instructor_tecnico,
    primer_apellido_instructor_tecnico,
    jornada,
    programa,
    modalidad,
    ficha,
    tipo_documento,
    contacto_aprendiz)
        VALUES
            ('0000000001',
            'Pancracio',
            'Josefino',
            'Lopez',
            'Arevalo',
            'James',
            'Riascos',
            1,
            1,
            2,
            1,
            1,
            4),

            ('0000000002',
            'Gerardo',
            NULL,
            'Daza',
            'Bolívar',
            'Aristoteles',
            'Palacios',
            2,
            2,
            1,
            2,
            2,
            1),

            ('0000000003',
            'Gustavo',
            NULL,
            'Petro',
            NULL,
            'José',
            'Ascanio',
            3,
            3,
            3,
            3,
            2,
            1),

            ('0000000004',
            'Anabel',
            'Valentina',
            'Conrado',
            'Aristizabal',
            'Jaimito',
            'El Cartero',
            1,
            1,
            1,
            1,
            2,
            2);

INSERT INTO cargos_profesionales(cargo)
    VALUES
        ('Psicológo'),
        ('Médico'),
        ('Jefe de psicología'),
        ('Jefe de medicina');

INSERT INTO profesionales
    (correo_sena,
    primer_nombre,
    segundo_nombre,
    primer_apellido,
    segundo_apellido,
    cargo)
        VALUES
        (
            'eduardo@perez.com',
            'Eduardo',
            'Andrés',
            'Pérez',
            'Molina',
            2
        ),

        (
            'elsa@rodriguez.com',
            'Elsa',
            'María',
            'López',
            'Arevalo',
            1
        ),

        (
            'Gabriela@garcia.com',
            'Gabriela',
            NULL,
            'García',
            NULL,
            3
        ),

        (
            'michell@genecco.com',
            'Michell',
            'Miguel',
            'Genecco',
            'Mendoza',
            4
        );

INSERT INTO sedes(nombre_sede)
    VALUES
        ('Sede Salitre'),
        ('Centro De Servicios Financieros - Chapinero');

INSERT INTO estados_citas(estado_cita)
    VALUES
        ('Pendiente'),
        ('En ejecución'),
        ('Finalizada'),
        ('Cancelada');

INSERT INTO motivos_citas(tipo_motivo_cita)
    VALUES
        ('Familiar'),
        ('Personal'),
        ('Social'),
        ('Laboral'),
        ('Académico'),
        ('Sentimental');

INSERT INTO citas
    (fecha_hora_agendamiento,
    fecha_hora_programada,
    fecha_hora_inicio,
    fecha_hora_fin,
    aprendiz,
    profesional,
    estado_cita,
    sede,
    motivo_cita)
        VALUES
            (
                '2026-11-05 22:15:00',
                '2026-11-07 14:00:00',
                '2026-11-07 14:00:00',
                '2026-11-07 14:30:00',
                1,
                1,
                1,
                2,
                6
            ),

            (
                '2026-11-04 21:45:00',
                '2026-11-07 14:50:00',
                NULL,
                NULL,
                2,
                1,
                4,
                2,
                5
            ),

            (
                '2026-10-05 00:00:00',
                '2026-10-07 10:00:00',
                '2026-10-07 10:00:00',
                '2026-10-07 11:00:00',
                3,
                1,
                3,
                1,
                1
            );


COMMIT;
SET foreign_key_checks = 1;
SET autocommit = 1;
SET foreign_key_checks = 0;
SET autocommit = 0;
USE bd_saiba;

-- Las siguientes sentencias "TRUNCATE",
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

-- Las siguientes sentencias "INSERT INTO",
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
        ('3534472'),
        ('3534473'),
        ('3534474'),
        ('3534475'),
        ('3534476'),
        ('3534477'),
        ('3534478'),
        ('3534479'),
        ('3534480'),
        ('3534481'),
        ('3534482'),
        ('3534483'),
        ('3534484'),
        ('3534485'),
        ('3534486'),
        ('3534487'),
        ('3534488'),
        ('3534489');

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
            NULL),

            ('3104528910',
            'camila.torres@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            (NULL,
            NULL,
            'Martha',
            'Lucía',
            'Rojas',
            'Castillo',
            '3117845120',
            'martha.rojas@hotmail.com'),

            ('3159023411',
            'diego.mora@outlook.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            (NULL,
            NULL,
            'Carlos',
            'Alberto',
            'Gómez',
            'Vega',
            '3126678934',
            'carlos.gomez@gmail.com'),

            ('3183349012',
            'valentina.reyes@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            ('3205512389',
            'sebastian.cruz@yahoo.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            (NULL,
            NULL,
            'Sandra',
            'Milena',
            'Herrera',
            'Pino',
            '3148891205',
            'sandra.herrera@gmail.com'),

            ('3017429816',
            'laura.ospina@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            ('3162098451',
            'andres.beltran@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            (NULL,
            NULL,
            'Jorge',
            'Enrique',
            'Quintero',
            'Suárez',
            '3175043218',
            'jorge.quintero@gmail.com'),

            ('3216784320',
            'natalia.vargas@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            ('3139876541',
            'mateo.salazar@outlook.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            (NULL,
            NULL,
            'Claudia',
            'Patricia',
            'Nieto',
            'Díaz',
            '3194321098',
            'claudia.nieto@gmail.com'),

            ('3028912345',
            'isabella.martinez@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            ('3107654329',
            'julian.cardenas@gmail.com',
            NULL,
            NULL,
            NULL,
            NULL,
            NULL,
            NULL),

            ('3142233445',
            'sofia.navarro@gmail.com',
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
            2),

            ('1000458921',
            'Camila',
            'Andrea',
            'Torres',
            'Ramos',
            'Carlos',
            'Mendoza',
            1,
            1,
            2,
            5,
            1,
            5),

            ('1098456120',
            'Samuel',
            'David',
            'Rojas',
            'Téllez',
            'Patricia',
            'Sánchez',
            2,
            2,
            2,
            6,
            2,
            6),

            ('1014892345',
            'Diego',
            'Alejandro',
            'Mora',
            'Patiño',
            'Fernando',
            'Vargas',
            3,
            3,
            1,
            7,
            1,
            7),

            ('1025678912',
            'Lucía',
            'Fernanda',
            'Gómez',
            'Ortiz',
            'Sandra',
            'Castro',
            1,
            1,
            2,
            8,
            2,
            8),

            ('1032456789',
            'Valentina',
            NULL,
            'Reyes',
            'Pardo',
            'Luis',
            'Gutiérrez',
            2,
            2,
            2,
            9,
            1,
            9),

            ('1001987654',
            'Sebastián',
            'Camilo',
            'Cruz',
            'León',
            'Diana',
            'Flórez',
            3,
            3,
            3,
            10,
            1,
            10),

            ('1076543219',
            'Mateo',
            'Felipe',
            'Herrera',
            'Silva',
            'Andrés',
            'Bermúdez',
            5,
            1,
            2,
            11,
            2,
            11),

            ('1019876543',
            'Laura',
            'Sofía',
            'Ospina',
            'Castaño',
            'Marcela',
            'Ríos',
            1,
            2,
            2,
            12,
            1,
            12),

            ('1023456780',
            'Andrés',
            'Mauricio',
            'Beltrán',
            'Peña',
            'Ricardo',
            'Lozano',
            2,
            3,
            1,
            13,
            1,
            13),

            ('1089123456',
            'Valeria',
            'Nicole',
            'Quintero',
            'Gil',
            'Paola',
            'Muñoz',
            1,
            1,
            2,
            14,
            2,
            14),

            ('1007891234',
            'Natalia',
            'Carolina',
            'Vargas',
            'Mora',
            'Javier',
            'Cárdenas',
            3,
            2,
            1,
            15,
            1,
            15),

            ('1012345678',
            'Mateo',
            NULL,
            'Salazar',
            'Ruiz',
            'Claudia',
            'Moreno',
            1,
            3,
            2,
            16,
            1,
            16),

            ('1091234567',
            'Daniel',
            'Esteban',
            'Nieto',
            'Acosta',
            'Héctor',
            'Pineda',
            2,
            1,
            2,
            17,
            2,
            17),

            ('1034567890',
            'Isabella',
            'María',
            'Martínez',
            'Soler',
            'Ángela',
            'Buitrago',
            3,
            2,
            1,
            18,
            1,
            18),

            ('1005678901',
            'Julián',
            'Andrés',
            'Cárdenas',
            'Reyes',
            'Óscar',
            'Cortés',
            5,
            3,
            2,
            19,
            1,
            19),

            ('1029876541',
            'Sofía',
            'Valentina',
            'Navarro',
            'Mesa',
            'Elena',
            'Ocampo',
            1,
            1,
            2,
            20,
            3,
            20);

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
        ),

        (
            'carmen.ruiz@sena.edu.co',
            'Carmen',
            'Elena',
            'Ruiz',
            'Gómez',
            1
        ),

        (
            'jorge.lopez@sena.edu.co',
            'Jorge',
            'Iván',
            'López',
            'Díaz',
            2
        ),

        (
            'paula.torres@sena.edu.co',
            'Paula',
            'Andrea',
            'Torres',
            'Rojas',
            1
        ),

        (
            'hernan.castro@sena.edu.co',
            'Hernán',
            NULL,
            'Castro',
            'Vargas',
            2
        ),

        (
            'diana.mora@sena.edu.co',
            'Diana',
            'Marcela',
            'Mora',
            'Herrera',
            1
        ),

        (
            'ricardo.silva@sena.edu.co',
            'Ricardo',
            'José',
            'Silva',
            'Cruz',
            3
        ),

        (
            'beatriz.ospina@sena.edu.co',
            'Beatriz',
            'Helena',
            'Ospina',
            'Pardo',
            2
        ),

        (
            'felipe.beltran@sena.edu.co',
            'Felipe',
            'Andrés',
            'Beltrán',
            'León',
            1
        ),

        (
            'monica.quintero@sena.edu.co',
            'Mónica',
            'Lucía',
            'Quintero',
            'Castaño',
            4
        ),

        (
            'alejandro.vargas@sena.edu.co',
            'Alejandro',
            NULL,
            'Vargas',
            'Peña',
            1
        ),

        (
            'carolina.salazar@sena.edu.co',
            'Carolina',
            'Isabel',
            'Salazar',
            'Gil',
            2
        ),

        (
            'mauricio.nieto@sena.edu.co',
            'Mauricio',
            'Alberto',
            'Nieto',
            'Mora',
            1
        ),

        (
            'sandram.martinez@sena.edu.co',
            'Sandra',
            'Milena',
            'Martínez',
            'Acosta',
            3
        ),

        (
            'esteban.cardenas@sena.edu.co',
            'Esteban',
            'David',
            'Cárdenas',
            'Soler',
            2
        ),

        (
            'laura.navarro@sena.edu.co',
            'Laura',
            'Cristina',
            'Navarro',
            'Reyes',
            1
        ),

        (
            'david.moreno@sena.edu.co',
            'David',
            'Santiago',
            'Moreno',
            'Mesa',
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
            ),

            (
                '2026-10-08 09:30:00',
                '2026-10-10 08:00:00',
                '2026-10-10 08:05:00',
                '2026-10-10 08:45:00',
                4,
                2,
                3,
                2,
                2
            ),

            (
                '2026-10-12 15:10:00',
                '2026-10-14 10:30:00',
                '2026-10-14 10:35:00',
                '2026-10-14 11:15:00',
                5,
                3,
                3,
                1,
                3
            ),

            (
                '2026-10-15 11:00:00',
                '2026-10-17 09:00:00',
                NULL,
                NULL,
                6,
                5,
                4,
                2,
                4
            ),

            (
                '2026-10-18 16:20:00',
                '2026-10-20 15:00:00',
                '2026-10-20 15:02:00',
                '2026-10-20 15:40:00',
                7,
                6,
                3,
                1,
                5
            ),

            (
                '2026-10-21 10:15:00',
                '2026-10-23 11:00:00',
                NULL,
                NULL,
                8,
                7,
                4,
                2,
                2
            ),

            (
                '2026-10-24 14:40:00',
                '2026-10-26 13:30:00',
                '2026-10-26 13:35:00',
                '2026-10-26 14:15:00',
                9,
                8,
                3,
                1,
                5
            ),

            (
                '2026-10-27 08:50:00',
                '2026-10-29 16:00:00',
                NULL,
                NULL,
                10,
                9,
                1,
                2,
                3
            ),

            (
                '2026-10-30 12:05:00',
                '2026-11-02 09:30:00',
                '2026-11-02 09:32:00',
                '2026-11-02 10:10:00',
                11,
                10,
                3,
                1,
                2
            ),

            (
                '2026-11-02 17:00:00',
                '2026-11-04 14:00:00',
                '2026-11-04 14:05:00',
                '2026-11-04 14:45:00',
                12,
                11,
                3,
                2,
                1
            ),

            (
                '2026-11-06 09:15:00',
                '2026-11-09 08:30:00',
                NULL,
                NULL,
                13,
                12,
                4,
                1,
                4
            ),

            (
                '2026-11-08 13:20:00',
                '2026-11-10 10:00:00',
                '2026-11-10 10:00:00',
                '2026-11-10 10:40:00',
                14,
                13,
                3,
                2,
                6
            ),

            (
                '2026-11-11 18:10:00',
                '2026-11-13 11:30:00',
                NULL,
                NULL,
                15,
                14,
                1,
                1,
                5
            ),

            (
                '2026-11-14 08:45:00',
                '2026-11-16 15:00:00',
                '2026-11-16 15:04:00',
                '2026-11-16 15:50:00',
                16,
                15,
                3,
                2,
                2
            ),

            (
                '2026-11-17 11:30:00',
                '2026-11-19 09:00:00',
                NULL,
                NULL,
                17,
                16,
                1,
                1,
                1
            ),

            (
                '2026-11-20 14:15:00',
                '2026-11-23 10:30:00',
                '2026-11-23 10:32:00',
                NULL,
                18,
                17,
                2,
                2,
                2
            ),

            (
                '2026-11-22 16:00:00',
                '2026-11-25 14:00:00',
                NULL,
                NULL,
                19,
                18,
                1,
                1,
                4
            ),

            (
                '2026-11-24 10:20:00',
                '2026-11-26 16:00:00',
                '2026-11-26 16:00:00',
                '2026-11-26 16:35:00',
                20,
                19,
                3,
                2,
                3
            );


COMMIT;
SET foreign_key_checks = 1;
SET autocommit = 1;
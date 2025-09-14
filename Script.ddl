-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-13 22:33:48 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp     NUMBER (10)  NOT NULL , 
     nombre_afp VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION_MEDICA 
    ( 
     id_atencion          NUMBER (10)  NOT NULL , 
     fecha_atencion       DATE  NOT NULL , 
     PACIENTE_id_paciente NUMBER (10)  NOT NULL , 
     MEDICO_id_medico     NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PK PRIMARY KEY ( id_atencion ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (10)  NOT NULL , 
     nombre_comuna    VARCHAR2 (100)  NOT NULL , 
     REGION_id_region NUMBER (10) 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE CONVENIO 
    ( 
     id_pago         NUMBER (10)  NOT NULL , 
     codigo_convenio VARCHAR2 (20)  NOT NULL , 
     institucion     VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE CONVENIO 
    ADD CONSTRAINT CONVENIO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE EFECTIVO 
    ( 
     id_pago NUMBER (10)  NOT NULL , 
     pago_id NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE EFECTIVO 
    ADD CONSTRAINT EFECTIVO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_esp              NUMBER (10)  NOT NULL , 
     nombre_especialidad VARCHAR2 (80)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_esp ) ;

CREATE TABLE MEDICO 
    ( 
     id_medico           NUMBER (10)  NOT NULL , 
     rut_medico          VARCHAR2 (12)  NOT NULL , 
     nombre_medico       VARCHAR2 (100)  NOT NULL , 
     fecha_ingreso       DATE  NOT NULL , 
     AFP_id_afp          NUMBER (10) , 
     SALUD_id_salud      NUMBER (10) , 
     ESPECIALIDAD_id_esp NUMBER (10) 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_medico ) ;

CREATE TABLE PACIENTE 
    ( 
     id_paciente      NUMBER (10)  NOT NULL , 
     rut_paciente     VARCHAR2 (12)  NOT NULL , 
     nombre_paciente  VARCHAR2 (100)  NOT NULL , 
     edad             NUMBER (3)  NOT NULL , 
     direccion        VARCHAR2 (100)  NOT NULL , 
     COMUNA_id_comuna NUMBER (10) 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( id_paciente ) ;

CREATE TABLE PAGO 
    ( 
     id_pago                     NUMBER (10)  NOT NULL , 
     fecha_pago                  DATE  NOT NULL , 
     monto                       NUMBER (10)  NOT NULL , 
     ATENCION_MEDICA_id_atencion NUMBER (10)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX PAGO__IDX ON PAGO 
    ( 
     ATENCION_MEDICA_id_atencion ASC 
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_PK PRIMARY KEY ( id_pago ) ;

CREATE TABLE REGION 
    ( 
     id_region     NUMBER (10)  NOT NULL , 
     nombre_region VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE SALUD 
    ( 
     id_salud     NUMBER (10)  NOT NULL , 
     nombre_salud VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE SALUD 
    ADD CONSTRAINT SALUD_PK PRIMARY KEY ( id_salud ) ;

CREATE TABLE TARJETA 
    ( 
     id_pago        NUMBER (10)  NOT NULL , 
     numero_tarjeta NUMBER (20)  NOT NULL , 
     banco          VARCHAR2 (50)  NOT NULL , 
     tipo_tarjeta   VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE TARJETA 
    ADD CONSTRAINT TARJETA_PK PRIMARY KEY ( id_pago ) ;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE CONVENIO 
    ADD CONSTRAINT CONVENIO_PAGO_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO 
    ( 
     id_pago
    ) 
;

ALTER TABLE EFECTIVO 
    ADD CONSTRAINT EFECTIVO_PAGO_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO 
    ( 
     id_pago
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_esp
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_esp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_SALUD_FK FOREIGN KEY 
    ( 
     SALUD_id_salud
    ) 
    REFERENCES SALUD 
    ( 
     id_salud
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_ATENCION_MEDICA_FK FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE TARJETA 
    ADD CONSTRAINT TARJETA_PAGO_FK FOREIGN KEY 
    ( 
     id_pago
    ) 
    REFERENCES PAGO 
    ( 
     id_pago
    ) 
;

--  ERROR: No Discriminator Column found in Arc FKArc_31 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc FKArc_31 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc FKArc_31 - constraint trigger for Arc cannot be generated

--  ERROR: No Discriminator Column found in Arc Arc_2 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc Arc_2 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc Arc_2 - constraint trigger for Arc cannot be generated



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            12
-- CREATE INDEX                             1
-- ALTER TABLE                             23
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   6
-- WARNINGS                                 0

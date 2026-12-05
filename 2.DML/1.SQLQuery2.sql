--Usando Base de datos Propia
use Turismo_BJBC
go

--Insertar datos a la tabla BJBC.Pais
select * from BJBC.Pais
select * from TURISMO_JLLB.JLLB.pais

INSERT INTO BJBC.Pais
select
	nombrepais,
	codigoiso as codigoiso,
	GETDATE() as fecha_registro
from TURISMO_JLLB.JLLB.pais

--cargar datos tabla nacionalidad
select *from BJBC.Nacionalidad
select * from TURISMO_JLLB.JLLB.nacionalidad

INSERT INTO BJBC.Nacionalidad
select
	nomnacionalidad as nomnacionalidad,
	idpais as idpais,
	GETDATE() AS Fecha_registro
from TURISMO_JLLB.JLLB.nacionalidad

--cargar datos a Tabla Region
select * from BJBC.Region
select * from TURISMO_JLLB.JLLB.Region

INSERT INTO BJBC.Region
select 
	nomregion as nomregion,
	codigoubigeo as codigoubigeo,
	idpais as idpais,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Region

--caegar datos a Tabla Subregion
select * from BJBC.Subregion
select * from TURISMO_JLLB.JLLB.Subregion

INSERT INTO BJBC.Subregion
select 
	nomsubregion as nomsubregion,
	codigo_ubigeo as codigo_ubigeo,
	idregion as idregion,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Subregion

--cargar datos a tabla ciudad
select * from BJBC.Ciudad
select * from TURISMO_JLLB.JLLB.Ciudad

INSERT INTO BJBC.Ciudad
select 
	nomciudad as nomciudad,
	codigo_ubigeo as codigo_ubigeo,
	idsubregion as idsubregion,
	getdate() as fecha_registro
from TURISMO_JLLB.JLLB.Ciudad

--cargar datos a tabla Direccion
select * from BJBC.Direccion
select * FROM TURISMO_JLLB.jllb.DIRECCION

DELETE BJBC.Direccion
dbcc CHECKIDENT ('BJBC.Direccion', reseed, 0)
ALTER TABLE BJBC.Direccion
ALTER COLUMN altitud DECIMAL(10,2) NULL;

ALTER TABLE BJBC.Direccion
ALTER COLUMN longitud DECIMAL(11,8) NULL;

INSERT INTO BJBC.Direccion
SELECT
    idciudad,
    tipo_calle,
    calle,
    numero,
    referencia,
    codigo_postal,
	GETDATE(),
    latitud,
    longitud,
    altitud
FROM TURISMO_JLLB.jllb.DIRECCION
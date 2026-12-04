--Usando Base de datos Propia
use Turismo_BJBC
go

--Comparar Tablas
select * from BJBC.Pais
select * from TURISMO_JLLB.JLLB.pais

--Insertar datos a la tabla BJBC.Pais
select * from BJBC.Pais

INSERT INTO BJBC.Pais
select
	nombrepais,
	codigoiso as codigoiso,
	GETDATE() as fecha_registro
from TURISMO_JLLB.JLLB.pais
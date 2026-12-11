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

--Tabla Cargo RRHH
Select * from RRHH.Cargo
Select * from TURISMO_JLLB.RRHH.Cargo

INSERT INTO RRHH.Cargo
Select
	nomcargo,
	descripcion,
	salario_base,
	GETDATE() as fecha_registro
from TURISMO_JLLB.RRHH.Cargo


--Tabla Tipo Documento
Select * from RRHH.TipoDocumento
Select * from TURISMO_JLLB.RRHH.TipoDocumento

INSERT INTO RRHH.TipoDocumento
Select
	nombredoc,
	abreviatura,
	GETDATE() as fecha_registro
from TURISMO_JLLB.RRHH.TipoDocumento


--Tabla Tipo Transporte
Select * from Transporte.Tipo_Transporte
Select * from TURISMO_JLLB.Transporte.Tipo_Transporte

INSERT INTO Transporte.Tipo_Transporte
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Transporte.Tipo_Transporte

--Tabla Medio_Pago
Select * from Ventas.Medio_Pago
Select * from TURISMO_JLLB.Ventas.Medio_Pago

delete Ventas.Medio_Pago
dbcc checkident("Ventas.Medio_Pago", reseed, 0)

INSERT INTO Ventas.Medio_Pago Values
('Efectivo Soles','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Efectivo Dólares','Efectivo',0.00,'Activo','2026-12-07 19:28:19.470'),
('Visa','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('Mastercard','Tarjeta',3.50,'Activo','2026-12-07 19:28:19.470'),
('American Express','Tarjeta',4.00,'Activo','2026-12-07 19:28:19.470'),
('Transferencia Bancaria','Transferencia',1.50,'Activo','2026-12-07 19:28:19.470'),
('Yape','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('Plin','Billetera Digital',1.00,'Activo','2026-12-07 19:28:19.470'),
('PayPal','Billetera Digital',4.50,'Activo','2026-12-07 19:28:19.470'),
('Western Union','Transferencia',5.00,'Activo','2026-12-07 19:28:19.470'),
('MoneyGram','Transferencia',5.50,'Activo','2026-12-07 19:28:19.470'),
('Bitcoin','Billetera Digital',2.00,'Activo','2026-12-07 19:28:19.470'),
('Tarjeta de Débito','Tarjeta',2.50,'Activo','2026-12-07 19:28:19.470'),
('Cheque','Transferencia',2.00,'Activo','2026-12-07 19:28:19.470'),
('Depósito Bancario','Transferencia',1.00,'Activo','2026-12-07 19:28:19.470');

--Tabla Tipo Paquete
Select * from Lugar.Tipo_Paquete
Select * from TURISMO_JLLB.Lugar.Tipo_Paquete

INSERT INTO lugar.Tipo_Paquete
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Lugar.Tipo_Paquete

--Tabla Tipo Habitacion
Select * from Hospedaje.Tipo_Habitacion
Select * from TURISMO_JLLB.Hospedaje.Tipo_Habitacion

INSERT INTO Hospedaje.Tipo_Habitacion
Select
	nombrehabitacion,
	capacidad_persona,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Tipo_Habitacion

--Tabla Tipo Alojamiento
Select * from Hospedaje.Tipo_Alojamiento
Select * from TURISMO_JLLB.Hospedaje.Tipo_Alojamiento

INSERT INTO Hospedaje.Tipo_Alojamiento
Select
	nombre_tipo,
	descripcion,
	icono_url,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Tipo_Alojamiento

--Tabla Categoria Proveedor
Select * from Compras.Categoria_Proveedor
Select * from TURISMO_JLLB.Compras.Categoria_Proveedor

INSERT INTO Compras.Categoria_Proveedor
Select
	nomcat_proveedor,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Compras.Categoria_Proveedor

--Tabla Estado Reserva
Select * from Ventas.Estado_Reserva
Select * from TURISMO_JLLB.Ventas.Estado_Reserva

INSERT INTO Ventas.Estado_Reserva
Select
	nombre,
	descripcion,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Ventas.Estado_Reserva

--Tabla Lugar Turistico
Select * from lugar.Lugar_turistico
Select * from TURISMO_JLLB.Lugar.Lugar_turistico

delete lugar.Lugar_turistico
dbcc checkident ("lugar.Lugar_turistico", reseed, 0)

INSERT INTO lugar.Lugar_turistico
Select
	nombre,
	descripcion,
	precio_entrada,
	horario_apertura,
	horario_cierre,
	califacion as calificacion,
	estado,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Lugar.Lugar_turistico

--Tabla Paquete 
Select * from lugar.Paquete
Select * from TURISMO_JLLB.Lugar.Paquete

delete lugar.paquete
dbcc checkident ("lugar.paquete", reseed, 0)

INSERT INTO lugar.Paquete
Select
	nombre_paquete,
	idtipopaquete,
	duracion_dias,
	duracion_noches,
	precio_base,
	precio_persona_adicional,
	capacidad_min,
	capacidad_max,
	inc_hospedaje,
	inc_transporte,
	inc_alimentacion,
	inc_guia,
	estado_paquete,
	GETDATE() as fecha_registro,
	descripcion
from TURISMO_JLLB.Lugar.Paquete

--Tabla Paquete Lugar
Select * from lugar.Paquete_Lugar
Select * from TURISMO_JLLB.Lugar.Paquete_Lugar

INSERT INTO lugar.Paquete_Lugar
Select
	idpaquete,
	idlugarturistico,
	orden_visita,
	tiempo_visita_horas,
	getdate() as fecha_registro
from TURISMO_JLLB.Lugar.Paquete_Lugar

--Tabla Direccion Lugar
Select * from lugar.DireccionLugar_Turistico
Select * from TURISMO_JLLB.Lugar.Direccion_LugarTuristico

INSERT INTO lugar.DireccionLugar_Turistico
Select
	idlugarturistico,
	iddireccion,
	tipo_direccion,
	Referencia as referencia,
	es_principal,
	GETDATE () as fecha_registro
from TURISMO_JLLB.Lugar.Direccion_LugarTuristico


--Tabla RRHH Persona
Select * from RRHH.Persona
Select * from TURISMO_JLLB.RRHH.Persona

delete rrhh.Persona
dbcc checkident ("rrhh.Persona", reseed, 0)

INSERT INTO RRHH.Persona
Select
	tipo_persona,
	nombres,
	apaterno,
	amaterno,
	razon_social,
	nombre_comercial,
	idtipodocumento,
	numero_documento,
	'(+51)'+telefono as telefono,
	email,
	idnacionalidad,
	estado,
	GETDATE () as fecha_registro
from TURISMO_JLLB.RRHH.Persona
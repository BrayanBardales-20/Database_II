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

--Tabla Proveedor
SELECT * FROM Compras.Proveedor
SELECT * FROM TURISMO_JLLB.Compras.Proveedor

insert into compras.Proveedor
select
	idpersona,
	cod_proveedor,
	fecha_inicio_relacion,
	fecha_fin_relacion,
	sitio_web,
	requiere_contrato,
	estado_proveedor,
	observaciones,
	idcat_proveedor,
	getdate() as fecha_Registro
from TURISMO_JLLB.Compras.Proveedor


--Tabla Compras.Direccion_Proveedor
select * from Compras.Direccion_Proveedor
select * from TURISMO_JLLB.Compras.Direccion_Proveedor

insert into Compras.Direccion_Proveedor
select *
from TURISMO_JLLB.Compras.Direccion_Proveedor

-- Tabla Hospedaje Alojamiento
SELECT * from Hospedaje.Alojamiento
select * from TURISMO_JLLB.Hospedaje.Alojamiento

insert into Hospedaje.Alojamiento
SELECT
	idtipoalojamiento,
	nombre,
	telefono,
	correo,
	Categoria_Estrellas,
	GETDATE() AS fecha_registro
FROM TURISMO_JLLB.Hospedaje.Alojamiento

-- Tabla Hospedaje.Direccion_Alojamiento
select * from Hospedaje.Direccion_Alojamiento
select * from TURISMO_JLLB.Hospedaje.Direccion_Alojamiento

insert into Hospedaje.Direccion_Alojamiento
select*
from TURISMO_JLLB.Hospedaje.Direccion_Alojamiento

--Tabla Proveedor Alojamiento
select * from Hospedaje.Proveedor_Alojamiento
select * from TURISMO_JLLB.Hospedaje.Proveedor_Alojamiento

insert into Hospedaje.Proveedor_Alojamiento
select
	idpersona,
	idalojamiento,
	getdate() as fecha_registro
from Turismo_JLLB.Hospedaje.Proveedor_Alojamiento

--Tabla Hospedaje.Habitacion
SELECT * from Hospedaje.Habitacion
select * from Turismo_JLLB.Hospedaje.Habitacion

INSERT INTO Hospedaje.Habitacion
select
	idpersona,
	idalojamiento, 
	numero_habitacion,
	idtipohabitacion,
	precio_noche,
	estado,
	descripcion,
	getdate() as fecha_Registro
from Turismo_JLLB.Hospedaje.Habitacion
where estado <> 'Fuera_Servicio'

--Tabla Proveedor Alojamiento
SELECT * from Hospedaje.Proveedor_Alojamiento
SELECT * from TURISMO_JLLB.Hospedaje.Proveedor_Alojamiento

INSERT INTO Hospedaje.Proveedor_Alojamiento
select
	idpersona,
	idalojamiento,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Hospedaje.Proveedor_Alojamiento

-- Tabla Transporte Vehiculo
select * from Transporte.Vehiculo
select * from TURISMO_JLLB.Transporte.Vehiculo

insert into Transporte.Vehiculo
select 
	idproveedor as idproveedor,
	placa as placa,
	marca as marca,
	modelo as modelo,
	capacidad_pasajeros as capacidad_pasajeros,
	anio_fabricacion as anio_frabricacion,
	precio_km as precio_km,
	precio_hora as precio_hora,
	estado_vehiculo as estado_vehiculo,
	idtipotransporte as idtipotransporte,
	getdate() as fecha_registro, -- arreglar fecha registro
	precio_dia as precio_dia
from Turismo_JLLB.Transporte.Vehiculo

--Tabla Paquete_Hospedaje
SELECT * from Lugar.Paquete_Hospedaje
select * from TURISMO_JLLB.Lugar.Paquete_Hospedaje

INSERT INTO Lugar.Paquete_Hospedaje
select
	idpaquete,
	idproveedor,
	noches,
	precio_noche,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Lugar.Paquete_Hospedaje

--Tabla Empleado
SELECT * from rrhh.Empleado
select * from TURISMO_JLLB.RRHH.Empleado

insert into RRHH.Empleado
select
	*
from TURISMO_JLLB.RRHH.Empleado

--Tabla Direccion Empleado
SELECT * from rrhh.Direccion_Empleado
select * from TURISMO_JLLB.RRHH.Direccion_Empleado

insert into RRHH.Direccion_Empleado
select
	*
from TURISMO_JLLB.RRHH.Direccion_Empleado

--Tabla Cliente
select * from Ventas.Cliente
select * from TURISMO_JLLB.Ventas.Cliente

insert into Ventas.Cliente
select 
	idpersona,
	fecha_nacimiento,
	genero,
	preferencias_viaje as preferencia_viaje,
	contacto_emergencia,
	telefono_emergencia,
	observaciones,
	puntos_fidelidad,
	getdate() as fecha_registro,
	nivel_cliente
from TURISMO_JLLB.Ventas.Cliente

--Tabla direccion cliente
SELECT * from ventas.Direccion_Cliente
select * from TURISMO_JLLB.Ventas.Direccion_Cliente

INSERT INTO ventas.Direccion_Cliente
select *
from TURISMO_JLLB.Ventas.Direccion_Cliente

--Tabla reserva
delete ventas.Reserva
dbcc checkident ("ventas.Reserva",reseed, 0)

SELECT * from ventas.Reserva
SELECT * FROM TURISMO_JLLB.Ventas.Reserva

INSERT INTO ventas.Reserva
select
	codigo_reserva,
	idcliente,
	idpaquete,
	idempleado,
	idalojamiento,
	idhabitacion,
	fecha_reserva,
	fecha_inicio,
	fecha_termini,
	numero_persona,
	precio_total,
	idestadoreserva,
	observaciones,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Ventas.Reserva

--Tabla Pago
delete ventas.pago
dbcc checkident ("ventas.pago",reseed, 0)

SELECT * from ventas.Pago
SELECT * FROM TURISMO_JLLB.Ventas.Pago

INSERT INTO ventas.Pago
select
	idreserva,
	idmediopago,
	monto,
	fecha_pago,
	num_operacion,
	comprobante,
	estado_pago,
	GETDATE() as fecha_registro
from TURISMO_JLLB.Ventas.Pago

--Tabla Reserva_Transporte
SELECT * from Transporte.Reserva_Transporte
SELECT * FROM TURISMO_JLLB.Transporte.Reserva_Transporte

INSERT INTO Transporte.Reserva_Transporte
select *
from TURISMO_JLLB.Transporte.Reserva_Transporte

--Tabla Reserva Habitacion
SELECT * from Hospedaje.Reserva_Habitacion
SELECT * FROM TURISMO_JLLB.Hospedaje.Reserva_Habitacion

INSERT INTO Hospedaje.Reserva_Habitacion
select
	idreserva,
	idhabitacion,
	fecha_checkin,
	fecha_checkout,
	precio_noche,
	getdate() as fecha_registro
from TURISMO_JLLB.Hospedaje.Reserva_Habitacion
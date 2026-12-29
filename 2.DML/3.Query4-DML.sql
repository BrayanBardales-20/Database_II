-- =====================================================================
-- CONSULTAS BÁSICAS CON SELECT, FROM, WHERE, ORDER BY Y TOP
-- =====================================================================

-- Consulta 1: Mostrar los 10 alimentos con mayor cantidad disponible
select top 10
	Nombre,
	Cantidad,
	UnidadMedida,
	FechaVencimiento
from BJBC.Alimentos
order by Cantidad desc;

-- Consulta 2: Listar las 5 empresas donantes activas ordenadas alfabéticamente
select top 5
	RazonSocial,
	RUC,
	Telefono,
	Correo
from BJBC.EmpresasDonantes
where Estado = 1 -- Activo = 1, Inactivo = 0
order by 1 asc;

select * from BJBC.EmpresasDonantes

-- Consulta 3: Mostrar los 3 alimentos más próximos a vencer (fecha de vencimiento más cercana)
select top 3
	Nombre,
	FechaIngreso,
	FechaVencimiento,
	-- DATEDIFF => CALCULA LA DIFERENCIA ENTRE DOS FECHAS
	DATEDIFF(DAY, GETDATE(), FechaVencimiento) as DiasRestantes
from BJBC.Alimentos
where FechaVencimiento > getdate()
order by FechaVencimiento asc;

-- Consulta 4: Listar las primeras 5 organizaciones del distrito de 'Llacanora'
select top 5
	A.Nombre,
	C.nomdistrito,
	A.Responsable,
	A.Telefono
from BJBC.Organizaciones A
INNER JOIN BJBC.Distrito C
ON A.IdDistrito = C.idDistrito
where C.idDistrito = 3

select * from BJBC.Distrito

-- Consulta 5: Mostrar los 8 alimentos de la categoría 'Granos y Cereales' con mayor cantidad
select top 8
	A.Nombre,
	A.Cantidad,
	A.UnidadMedida,
	C.NombreCategoria
from BJBC.Alimentos A
INNER JOIN BJBC.CategoriaAlimento C
ON A.IdCategoria = C.IdCategoria
WHERE C.NombreCategoria = 'Granos y Cereales'
order by A.Cantidad desc;

select * from BJBC.CategoriaAlimento

-- Consulta 6: Listar las 5 empresas donantes inactivas (Estado = 0)
select top 5
	RazonSocial,
	RUC,
	Telefono,
	RUC,
	Estado
from BJBC.EmpresasDonantes
where Estado = 0;

-- Consulta 7: Mostrar los 10 alimentos ingresados más recientemente (últimos 10 ingresos)
select top 10
	Nombre,
	FechaIngreso,
	Cantidad,
	UnidadMedida
from BJBC.Alimentos
order by FechaIngreso desc;

-- Consulta 8: Listar las primeras 3 organizaciones con responsable que contenga 'María'
select 
	Nombre,
	Responsable,
	Telefono
from BJBC.Organizaciones
where Responsable LIKE '%os%'

/*
'P%' todos los q inicias en P seguido de cualquier caracter
'%a' todos los que terminas en a de cualquier caracter anterior
'%os%' todos los que contengan os en cualquier parte del texto
'J_ana' longitud con un caracter o posicion especifica
'[ACL]%' que empiece con la letra A C o L
*/

-- Consulta 9: Mostrar los 5 alimentos con fecha de vencimiento en el año 2027
select
	Nombre,
	FechaVencimiento,
	Cantidad,
	UnidadMedida,
	Estado
from BJBC.Alimentos
where year(FechaVencimiento) = 2027

-- Consulta 10: Listar las 5 organizaciones de los distritos de 'Cajamarca' o 'Jesus'
select top 5
	A.Nombre as Organizacion,
	B.nomdistrito as Distrito,
	A.Responsable,
	A.Telefono
from BJBC.Organizaciones A
INNER JOIN BJBC.Distrito B
ON A.IdDistrito = B.idDistrito
WHERE B.idDistrito = 1

select * from BJBC.Distrito

-- =====================================================================
-- CONSULTAS CON FUNCIONES INTEGRADAS, JOINS, GROUP BY Y HAVING
-- =====================================================================

-- Consulta 1: Contar el número total de entregas realizadas por cada organización
select 
	A.Nombre AS Organizacion,
	A.Responsable,
	count(C.IdEntrega) as Entregas,
	sum(C.CantidadEntregada) as CantidadEntregasTotales
from BJBC.Organizaciones A
INNER JOIN BJBC.Entregas C
ON A.IdOrganizacion = C.IdOrganizacion
group by A.Nombre, A.Responsable
order by CantidadEntregasTotales desc;


select * from BJBC.Organizaciones
select * from BJBC.Entregas

-- Consulta 2: Mostrar las organizaciones que han recibido más de 3 entregas
select
	O.Nombre as Organizacion,
	COUNT(E.IdEntrega) as TotalEntregas
from BJBC.Organizaciones O
INNER JOIN BJBC.Entregas E
ON O.IdOrganizacion = E.IdOrganizacion
group by O.Nombre
having count(E.IdEntrega) > 2;

-- Consulta 3: Calcular la cantidad promedio entregada por cada empresa donante
select 
	E.RazonSocial,
	E.RUC,
	count(A.IdEmpresa) as VecesDonadas,
	SUM(A.Cantidad) as CanidadTotalDonada,
	AVG(A.Cantidad) AS CantidadPromedioDonada
from BJBC.EmpresasDonantes E
INNER JOIN BJBC.Alimentos A
ON E.IdEmpresa = A.IdEmpresa
group by E.RazonSocial, E.RUC;

select * from BJBC.EmpresasDonantes
select * from BJBC.Alimentos

-- Consulta 4: Mostrar las empresas que han donado más de 300 -> 400 unidades en total
select 
	E.RazonSocial,
	E.RUC,
	SUM(A.Cantidad) as CanidadTotalDonada
from BJBC.EmpresasDonantes E
INNER JOIN BJBC.Alimentos A
ON E.IdEmpresa = A.IdEmpresa
group by E.RazonSocial, E.RUC
having sum(A.Cantidad) >= 400;

select * from BJBC.EmpresasDonantes
select * from BJBC.Alimentos

-- Consulta 5: Contar cuántos alimentos de cada categoría han sido donados
select 
	C.NombreCategoria AS Categoria,
	sum(A.Cantidad) as CantidadAlimentos
from BJBC.CategoriaAlimento C
INNER JOIN BJBC.Alimentos A
ON A.IdCategoria = C.IdCategoria
group by C.NombreCategoria;

select * from BJBC.CategoriaAlimento
select * from BJBC.Alimentos

-- Consulta 6: Mostrar las categorías con más de 3 alimentos registrados
select 
	C.NombreCategoria,
	Count(A.IdCategoria) as CategoriaConMasAlimentos
from BJBC.CategoriaAlimento C
INNER JOIN BJBC.Alimentos A
ON C.IdCategoria = A.IdCategoria
group by C.NombreCategoria
having count(A.IdCategoria) > 3;

select * from BJBC.CategoriaAlimento
select * from BJBC.Alimentos

-- Consulta 7: Encontrar la fecha de la entrega más reciente y la más antigua por organización
select
    O.Nombre,
    MAX(E.FechaEntrega) as EntregaMasReciente,
    MIN(E.FechaEntrega) as EntregaMasAntigua
from BJBC.Organizaciones O
INNER JOIN BJBC.Entregas E
    ON O.IdOrganizacion = E.IdOrganizacion
group by O.Nombre;

select * from BJBC.Organizaciones
select * from BJBC.Entregas

-- Consulta 8: Mostrar las organizaciones que han recibido alimentos de más de 5 -> 3 categorías diferentes
select
    O.Nombre,
    COUNT(A.IdCategoria) as CategoriasDiferentes
from BJBC.Organizaciones O
INNER JOIN BJBC.Entregas E
ON O.IdOrganizacion = E.IdOrganizacion
INNER JOIN BJBC.Alimentos A
ON E.IdAlimento = A.IdAlimento
group by O.Nombre
having COUNT(A.IdCategoria) > 3;

select * from BJBC.Organizaciones
select * from BJBC.Alimentos
select * from BJBC.Entregas

-- Consulta 9: Calcular estadísticas de entregas por distrito
select
    D.nomdistrito,
    count(E.IdEntrega) as TotalEntregas,
    sum(E.CantidadEntregada) as CantidadTotalEntregada,
    AVG(CAST(E.CantidadEntregada as DECIMAL(10,2))) as CantidadPromedio,
    max(E.CantidadEntregada) as EntregaMayor,
    min(E.CantidadEntregada) as EntregaMenor
from BJBC.Distrito D
INNER JOIN BJBC.Organizaciones O
on D.idDistrito = O.IdDistrito
INNER JOIN BJBC.Entregas E
on O.IdOrganizacion = E.IdOrganizacion
group by D.nomdistrito;

-- Consulta 10: Mostrar las empresas que han donado alimentos con fecha de vencimiento menor a 6 meses
select 
	ED.RazonSocial as Empresa,
	ED.RUC,
	COUNT(A.IdAlimento) as AlimentoProximoVencer,
	min(A.FechaVencimiento) as VencMasCercana,
	sum(A.Cantidad) as CantidadenRiesgo
from BJBC.EmpresasDonantes ED
INNER JOIN BJBC.Alimentos A
ON A.IdEmpresa = ED.IdEmpresa
--DATEADD sumar o restar cantidad determinadas de tiempo
where A.FechaVencimiento <= DATEADD(MONTH, 6, GETDATE())
group by ED.RazonSocial, ED.RUC
having count(A.IdAlimento) > 0

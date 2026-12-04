-- Formas de INSERTAR Datos
use Turismo_BJBC;
go
--1ra Forma Larga
Select * from BJBC.Pais

--no se inserta idpais, porque es identity
INSERT INTO BJBC.Pais (nombrepais, codigoiso, fecha_registro) VALUES ('Perú','PER',GETDATE())

dbcc CHECKIDENT ('BJBC.Pais', reseed, 0)

delete BJBC.Pais;
--2da Forma Corta
INSERT INTO BJBC.Pais VALUES ('Argentina','ARG',GETDATE())

Select * from BJBC.Pais
--3ra Forma

Select distinct
country as nombrepais
from Northwind.dbo.customers
order by 1 asc

INSERT INTO BJBC.Pais
SELECT DISTINCT country AS nombrepais,
    CASE country
        WHEN 'Belgium' THEN 'BEL'
        WHEN 'Brazil' THEN 'BRA'
        WHEN 'Argentina' THEN 'ARG'
        WHEN 'France' THEN 'FRA'
        WHEN 'Germany' THEN 'DEU'
        WHEN 'Mexico' THEN 'MEX'
        WHEN 'Spain' THEN 'ESP'
        WHEN 'UK' THEN 'GBR'
        WHEN 'USA' THEN 'USA'
        WHEN 'Venezuela' THEN 'VEN'
        WHEN 'Austria' THEN 'AUT'
        WHEN 'Canada' THEN 'CAN'
        WHEN 'Denmark' THEN 'DNK'
        WHEN 'Finland' THEN 'FIN'
        WHEN 'Ireland' THEN 'IRL'
        WHEN 'Italy' THEN 'ITA'
        WHEN 'Norway' THEN 'NOR'
        WHEN 'Poland' THEN 'POL'
        WHEN 'Portugal' THEN 'PRT'
        WHEN 'Sweden' THEN 'SWE'
        WHEN 'Switzerland' THEN 'CHE'
        ELSE 'N/A'
    END AS CodigoISO,
    GETDATE() AS FECHA_REGISTRO
FROM Northwind.dbo.Customers
where country <> 'Argentina'
ORDER BY nombrepais ASC;

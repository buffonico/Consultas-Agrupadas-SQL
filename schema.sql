-- DESAFIO 2 - CONSULTAS AGRUPADAS
**************************************************************************************
CREATE DATABASE desafio_2_consultas_agrupadas;

\c desafio_2_consultas_agrupadas;

CREATE TABLE INSCRITOS(cantidad INT, fecha DATE, fuente VARCHAR);

INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 44, '2021-01-01', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 56, '2021-01-01', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 39, '2021-01-02', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 81, '2021-01-02', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 12, '2021-01-03', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 91, '2021-01-03', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 48, '2021-01-04', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 45, '2021-01-04', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 55, '2021-01-05', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 33, '2021-01-05', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 18, '2021-01-06', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 12, '2021-01-06', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 34, '2021-01-07', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 24, '2021-01-07', 'Página' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 83, '2021-01-08', 'Blog' );
INSERT INTO INSCRITOS(cantidad, fecha, fuente) VALUES ( 99, '2021-01-08', 'Página' );

-- 1.	¿Cuántos registros hay?
SELECT * FROM inscritos;

-- 2.	¿Cuántos inscritos hay en total?
SELECT COUNT(*) AS total_registros FROM inscritos;

SELECT SUM(cantidad) AS total_inscritos FROM inscritos;

-- 3.	¿Cuál o cuáles son los registros de mayor antigüedad?
SELECT *, fecha AS registro_mas_antiguo FROM inscritos WHERE fecha = (
    SELECT fecha FROM inscritos ORDER BY fecha ASC LIMIT 1 );

-- 4.	¿Cuántos inscritos hay por día? (Indistintamente de la fuente de inscripción)
SELECT fecha, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fecha ORDER BY fecha ASC;

-- 5.	¿Cuántos inscritos hay por fuente?
SELECT fuente, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fuente;

-- 6.	¿Qué día se inscribió la mayor cantidad de personas? Y ¿Cuántas personas se inscribieron en ese día?

SELECT fecha, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fecha ORDER BY total_inscritos DESC LIMIT 1;

-- 7.	¿Qué día se inscribieron la mayor cantidad de personas utilizando el blog? ¿Cuántas personas fueron? 
-- (si hay más de un registro con el máximo de personas, considera solo el primero)
SELECT fecha, cantidad AS mayor_cantidad FROM inscritos WHERE fuente = 'Blog' ORDER BY cantidad DESC LIMIT 1;

-- 8.	¿Cuál es el promedio de personas inscritas por día? Toma en consideración que la base de datos tiene un registro de 8 días, es decir, se obtendrán 8 promedios.
SELECT fecha, ROUND(AVG(cantidad)::numeric, 1) AS inscritos_por_dia FROM inscritos GROUP BY fecha ORDER BY fecha ASC;

-- 9.	¿Qué días se inscribieron más de 50 personas?
SELECT fecha, SUM(cantidad) AS total_inscritos FROM inscritos GROUP BY fecha HAVING SUM(cantidad) > 50 ORDER BY fecha ASC;

-- 10.	¿Cuál es el promedio por día de personas inscritas? Considerando sólo calcular desde el tercer día.
SELECT fecha, ROUND(AVG(cantidad):: numeric, 1) AS promedio_diario FROM inscritos WHERE fecha >= '2021-01-03' GROUP BY fecha ORDER BY fecha ASC;
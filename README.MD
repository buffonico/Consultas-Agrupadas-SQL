# Desafío 2 - Consultas Agrupadas en PostgreSQL

## Link Desafio
https://github.com/buffonico/Consultas-Agrupadas-SQL

## Descripción del Proyecto

-- Desafío de SQL (PostgreSQL), consultas agrupadas. 

-- Se piden los registros e inscripciones a través de dos vías Blog y Página web,

## Conceptos aplicados

-- COUNT(), SUM(), AVG()
-- GROUP BY
-- WHERE y HAVING
-- ORDER BY, ASC, DESC y LIMIT
-- Subconsultas

## Script de Creación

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


## Desarrollo.

-- 1. ¿Cuántos registros hay?

-- 2. ¿Cuántos inscritos hay en total?

-- 3. ¿Cuál o cuáles son los registros de mayor antigüedad?

-- 4. ¿Cuántos inscritos hay por día? (Indistintamente de la fuente de inscripción)

-- 5. ¿Cuántos inscritos hay por fuente?

-- 6. ¿Qué día se inscribió la mayor cantidad de personas y cuántas se inscribieron?

-- 7. ¿Qué día se inscribieron la mayor cantidad de personas utilizando el blog y cuántas fueron?

-- 8. ¿Cuál es el promedio de personas inscritas por día? (8 días = 8 promedios)

-- 9. ¿Qué días se inscribieron más de 50 personas?

-- 10. ¿Cuál es el promedio por día de personas inscritas considerando sólo desde el tercer día?

Desarrollado por Israel Aguilera G. 2026

-- caso 1

SELECT 
    TO_CHAR(numrut_cli, '99G999G999') || '-' || dvrut_cli AS "RUT Cliente",
    INITCAP(nombre_cli) || ' ' || INITCAP(appaterno_cli) || ' ' || INITCAP(apmaterno_cli) AS "Nombre Completo Cliente",
    direccion_cli AS "Direcci�n Cliente",
    TO_CHAR(fonofijo_cli) AS "Fono Cliente",
    TO_CHAR(celular_cli) AS "Celular Cliente",
    TO_CHAR(renta_cli, 'L999G999') AS "Renta Cliente",
    CASE
        WHEN renta_cli > 500000 THEN 'TRAMO 1'
        WHEN renta_cli BETWEEN 400000 AND 500000 THEN 'TRAMO 2'
        WHEN renta_cli BETWEEN 200000 AND 399999 THEN 'TRAMO 3'
        ELSE 'TRAMO 4'
    END AS "Tramo Renta Cliente"
FROM cliente
WHERE celular_cli IS NOT NULL
  AND renta_cli BETWEEN &renta_min AND &renta_max
ORDER BY INITCAP(nombre_cli) || ' ' || INITCAP(appaterno_cli) || ' ' || INITCAP(apmaterno_cli);


-- caso 2
SELECT 
    e.id_categoria_emp AS "CODIGO_CATEGORIA",
    INITCAP(c.desc_categoria_emp) AS "DESCRIPCION_CATEGORIA",
    COUNT(e.numrut_emp) AS "CANTIDAD_EMPLEADOS",
    INITCAP(s.desc_sucursal) AS "SUCURSAL",
    TO_CHAR(ROUND(AVG(e.sueldo_emp), 0), 'L9G999G999') AS "SUELDO_PROMEDIO"
FROM empleado e
JOIN categoria_empleado c 
    ON e.id_categoria_emp = c.id_categoria_emp
JOIN sucursal s 
    ON e.id_sucursal = s.id_sucursal
GROUP BY e.id_categoria_emp, c.desc_categoria_emp, s.desc_sucursal
ORDER BY e.id_categoria_emp, s.desc_sucursal;


-- caso 3
SELECT 
    t.id_tipo_propiedad AS "CODIGO_TIPO",
    INITCAP(t.desc_tipo_propiedad) AS "DESCRIPCION_TIPO",
    COUNT(p.nro_propiedad) AS "TOTAL_PROPIEDADES",
    TO_CHAR(ROUND(AVG(p.valor_arriendo), 0), 'L9G999G999') AS "PROMEDIO_ARRIENDO",
    ROUND(AVG(p.superficie), 2) AS "PROMEDIO_SUPERFICIE",
    TO_CHAR(ROUND(AVG(p.valor_arriendo / p.superficie), 0), 'L99G999G999') AS "VALOR_ARRIENDO_M2",
    CASE
        WHEN AVG(p.valor_arriendo / p.superficie) > 10000 THEN 'Alto'
        WHEN AVG(p.valor_arriendo / p.superficie) BETWEEN 6000 AND 9999 THEN 'Medio'
        ELSE 'Econ�mico'
    END AS "CLASIFICACION"
FROM propiedad p
JOIN tipo_propiedad t 
    ON p.id_tipo_propiedad = t.id_tipo_propiedad
GROUP BY t.id_tipo_propiedad, t.desc_tipo_propiedad
ORDER BY t.id_tipo_propiedad;

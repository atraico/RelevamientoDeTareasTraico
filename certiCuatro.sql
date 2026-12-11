SELECT 
    `id emision`, 
    envio_de_archivo, 
    servicio, 
    distribuidora, 
    cabecera,
    facturas,
    0 AS rebotes,
    caratulas, 
    `listado de control`
FROM (
    SELECT pg.id_emision as `id emision`,
        DATE_FORMAT(em.fecha, '%d/%m/%Y') as envio_de_archivo, 
        se.nombre as servicio,
        di.nombre_corto as distribuidora,
        ca.nombre as cabecera,
        sum(IFNULL(pg.facturas, 0)) as facturas,
        sum(pg.caratula) as caratulas,
        sum(pg.ldc) as `listado de control` 
    FROM t_emisiones em
    JOIN t_servicios se USING(id_servicio)
    JOIN t_distris di USING (id_distri)
    JOIN t_porciones_generadas pg USING(id_emision)
    JOIN v_porciones_todas po 
      ON po.id_porcion = pg.id_porcion 
     AND po.id_servicio = se.id_servicio
    JOIN t_cabeceras ca USING(id_cabecera, convenio)
    WHERE  di.id_distri = 'CUY' 
        AND em.fecha between '2026-09-25' AND '2026-10-23'
    GROUP BY em.id_emision, id_cabecera, convenio
) AS BaseFacturas

UNION ALL

SELECT 
    `id emision`, 
    envio_de_archivo, 
    REPLACE(servicio, 'Comunes', 'Rebotes') AS servicio, 
    distribuidora, 
    cabecera,
    0 AS facturas,
    rebotes,
    0 AS caratulas, 
    0 AS `listado de control`
FROM (
    SELECT pg.id_emision as `id emision`,
        DATE_FORMAT(em.fecha, '%d/%m/%Y') as envio_de_archivo, 
        se.nombre as servicio,
        di.nombre_corto as distribuidora,
        ca.nombre as cabecera,
        sum(IFNULL(pg.facturas_noimp, 0)) as rebotes
    FROM t_emisiones em
    JOIN t_servicios se USING(id_servicio)
    JOIN t_distris di USING (id_distri)
    JOIN t_porciones_generadas pg USING(id_emision)
    JOIN v_porciones_todas po 
      ON po.id_porcion = pg.id_porcion 
     AND po.id_servicio = se.id_servicio
    JOIN t_cabeceras ca USING(id_cabecera, convenio)
    WHERE  di.id_distri = 'CUY' 
        AND em.fecha between '2026-09-22' AND '2026-10-23'
    GROUP BY em.id_emision, id_cabecera, convenio
) AS BaseRebotes
WHERE rebotes > 0 -- Solo agrega filas de rebotes si hay rebotes

ORDER BY `id emision`, cabecera, servicio;
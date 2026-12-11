SELECT pg.id_emision as `id emision`,
	DATE_FORMAT(em.fecha, '%d/%m/%Y') as envio_de_archivo, 
    -- if( length(trim(pg.id_proceso)) = 0 or pg.id_proceso is null, ' ', pg.id_proceso) as proceso,
    se.nombre as servicio,
	di.nombre_corto as distribuidora,
	ca.nombre as cabecera,
	-- concat( if(se.id_servicio='FAR','R',''), convenio) as conv,
	sum(IFNULL(pg.facturas, 0)) as facturas,
    sum(IFNULL(pg.facturas_noimp, 0)) as rebotes,
	sum(pg.caratula) as caratulas,
	sum(pg.ldc) as `listado de control` 
FROM t_emisiones em
JOIN t_servicios se USING(id_servicio)
JOIN t_distris di USING (id_distri)
-- JOIN t_archivoslog ar USING(id_emision)
JOIN t_porciones_generadas pg USING(id_emision)
JOIN v_porciones_todas po 
  ON po.id_porcion = pg.id_porcion 
 AND po.id_servicio = se.id_servicio
JOIN t_cabeceras ca USING(id_cabecera, convenio)
WHERE  di.id_distri = 'CTR' 
	AND em.fecha between '2026-09-25' AND '2026-10-15'
GROUP BY em.id_emision, id_cabecera, convenio;

SELECT DATE_FORMAT(em.fecha, '%d/%m/%Y') as fecha, 
    di.nombre_corto as distribuidora,
    pg.id_emision as `id emision`,
    -- se.nombre as servicio,
	pg.id_porcion,
	sum(IFNULL(pg.facturas, 0)) as avisos
	-- sum(pg.ldc) as `caratula/lci` info de caratulas impresas/concatenadas(ojo, no generamos nosotros las caratulas vienen pre generadas de ecogas)
FROM t_emisiones em
JOIN t_servicios se USING(id_servicio)
JOIN t_distris di USING (id_distri)
JOIN t_porciones_generadas pg USING(id_emision)
JOIN v_porciones_todas po 
  ON po.id_porcion = pg.id_porcion 
 AND po.id_servicio = se.id_servicio
JOIN t_cabeceras ca USING(id_cabecera, convenio)
WHERE  di.id_distri = 'CUY' 
	AND em.fecha between '2026-09-22' AND '2026-09-22'
    AND se.nombre = 'Avisos de Deuda'
GROUP BY em.id_emision, pg.id_porcion, convenio;
SELECT
em.fecha, di.nombre_corto
, if(di.nombre_corto='CENTRO' AND ca.convenio in('S','N'),'EMA','MailEX') as Postal ,
-- sum(IFNULL(pg.facturas, 0)) as facturas,
sum(IFNULL(pg.facturas_noimp, 0)) as rebotes
FROM t_emisiones em
JOIN t_servicios se USING(id_servicio)
JOIN t_distris di USING (id_distri)
JOIN t_porciones_generadas pg USING(id_emision)
JOIN v_porciones_todas po using(id_porcion,id_servicio)
JOIN t_cabeceras ca USING(id_cabecera, convenio)
join t_estados es using(id_emision, id_cabecera, convenio)
WHERE true
and em.id_servicio in ('FAC')
AND em.fecha between '2026-10-23' AND '2026-10-30'
AND IFNULL(pg.facturas_noimp, 0) > 0
GROUP BY em.fecha, di.nombre_corto, Postal
order by em.fecha desc;
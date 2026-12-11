
-- buscar emision
SELECT * FROM `db-ecog-impresion`.t_emisiones
order by id_emision desc;


-- buscar si esta en la generada vs la informada -- sirve para contrastar correcta subida de informacio9n
SELECT * FROM `db-ecog-impresion`.t_porciones_generadas
where id_emision = '13273';


SELECT * FROM `db-ecog-impresion`.t_porciones_informadas
where id_emision_pi = '13273'; --  and id_porcion = 'MZA-C1M1';

SELECT * FROM `db-ecog-impresion`.t_archivoslog
where id_emision = '13271';

-- revisar log
SELECT * FROM `db-ecog-impresion`.t_logs
order by ts_log desc;


select *
from `db-ecog-impresion`.t_archivoslog
where id_emision  = '12983';


select * 
from `db-ecog-impresion`.v_porciones_todas
where id_porcion = "MZA-C3S1";

SELECT * FROM `db-ecog-impresion`.t_archivoslog
where id_archivolog = 2026100688336;



call sp_valida_emision(13271);
CALL sp_get_cabeceras(13109);
call sp_valida_cabecera('13273', 'CUY_MAL-S');


SELECT * FROM `db-ecog-impresion`.t_logs
order by ts_log desc;



-- detonar emision 
set @variable = 13271;
delete from  `db-ecog-impresion`.t_porciones_informadas where id_emision_pi = @variable;
delete from `db-ecog-impresion`.t_porciones_generadas where id_emision in(@variable);
delete from `db-ecog-impresion`.t_archivoslog where id_emision in(@variable);
delete from `db-ecog-impresion`.t_emisiones where id_emision = @variable;

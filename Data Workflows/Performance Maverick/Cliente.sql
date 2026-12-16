SELECT
  ifnull(avta_sociedad_cd,"s/i")||ifnull(avta_organizacion_de_ventas_cd,"s/i")||ifnull(cli_solicitante_cd,"s/i")||ifnull(neg_unidad_negocio_cd,"s/i")||ifnull(neg_negocio_cd,"s/i")||ifnull(prod_categoria_cd,"s/i") as key_cliente,
  avta_sociedad_cd,
  concat(ifnull(avta_sociedad_desc,""),"-",avta_sociedad_cd) as Sociedad,
  avta_organizacion_de_ventas_cd,
  cli_solicitante_cd as cli_solicitante_cd_slt,
  ltrim(cli_solicitante_cd,"0") as cli_solicitante_cd,
  cli_solicitante_desc,
  neg_unidad_negocio_cd,
  neg_unidad_negocio_desc,
  neg_negocio_cd,
  vend_zona_de_ventas_desc,
  prod_categoria_cd,
  prod_categoria_desc,
  vend_zona_de_ventas_cd||cli_solicitante_cd as regional_red,
  sum(venta_neta_ml_amt) as venta_neta_ml_amt,
  if(sum(cantidad_muni_qty) is null,0, sum(cantidad_muni_qty)) + if(sum(peso_bruto_toneladas_qty) is null,0,sum(peso_bruto_toneladas_qty)) as cantidad_muni_qty_peso_bruto_T
FROM `softys-corp-access-prod.EERR_CLIENTE_SKU.EERR_CLIENTE_SKU`
where 
tec_lenguaje_txt="ES"
and avta_sociedad_cd in ("301","503") 
group by ALL
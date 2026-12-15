select 
distinct prod_categoria_desc
FROM `softys-corp-access-prod.EERR_CLIENTE_SKU.EERR_CLIENTE_SKU`
where 
tec_lenguaje_txt="ES"
and avta_sociedad_cd in ("301")--,"503") --Brasil, Peru
and  tpo_anomes_num >= "202601"
group by ALL
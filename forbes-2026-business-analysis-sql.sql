create database forbes_2000_analysis;

use forbes_2000_analysis;

#1. ¿Qué industria genera mayor ventas?
# Ranking de industria por ventas

select
    industry,
    count(*) as total_companies,
    round(sum(sales_billion_usd),2) as total_sales_billion
from forbes_2000_companies
group by industry
order by total_sales_billion desc;

#2.¿Qué países concentran el mayor valor de mercado?
# Valor de mercado por país

select
    headquarters,
    count(*) as total_companies,
    round (sum(market_value_billion_usd),2) as total_market_value
from forbes_2000_companies
group by headquarters 
order by total_market_value desc
limit 10;

#3. ¿Qué industrias son las mas rentables?
# Rentabilidad promedio de la industria 

select 
	industry,
    round(avg(profit_billion_usd),2) as avg_profit,
    round(sum(profit_billion_usd),2) as total_profit
from forbes_2000_companies
group by industry
order by avg_profit desc;


#4. ¿Qué empresas poseen mas activos?
#Empresas con mayores activos

select
    company,
    industry,
    headquarters,
    assets_billion_usd
from forbes_2000_companies
order by assets_billion_usd desc
limit 10;

#5. ¿Qué empresa obtiene el mayor margen de beneficio?
# Margen de beneficio

select 
     company,
     industry,
     round((profit_billion_usd /sales_billion_usd) * 100,2) as profit_margin_pct,
     sales_billion_usd,
     profit_billion_usd
from forbes_2000_companies
where sales_billion_usd > 0
order by profit_margin_pct desc
limit 10;

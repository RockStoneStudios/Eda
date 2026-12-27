SELECT sd.skills, COUNT(DISTINCT jpf.job_id) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sd.skill_id = sjd.skill_id 
WHERE jpf.job_work_from_home = TRUE AND jpf.job_title_short = 'Data Engineer'
GROUP BY sd.skills
ORDER BY demand_count DESC   
LIMIT 10;




/*

/*
Aquí está el desglose de las habilidades más demandadas para ingenieros de datos:
SQL y Python son, por mucho, las habilidades más demandadas, con alrededor de 29,000 ofertas de empleo cada una — casi el doble de la siguiente [cortado].
Las plataformas en la nube completan las habilidades principales, con AWS liderando con ~18,000 ofertas, seguida de Azure con ~14,000.
Apache Spark completa el top 5 con casi 13,000 ofertas, destacando la importancia de las habilidades de procesamiento de big data.

Conclusiones clave:
- SQL y Python siguen siendo las habilidades fundamentales para los ingenieros de datos.
- Las plataformas en la nube (AWS, Azure) son críticas para la ingeniería de datos moderna.
- Las herramientas de big data como Spark siguen siendo muy valoradas.
- Las herramientas de pipelines de datos (Airflow, Snowflake, Databricks) muestran una demanda creciente.
- Java y GCP completan el top 10 de las habilidades más solicitadas.
```
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘

*/
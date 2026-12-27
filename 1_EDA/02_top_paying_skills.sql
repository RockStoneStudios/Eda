/*
Pregunta: ¿Cuáles son las habilidades mejor pagadas para los ingenieros de datos?
- Calcula el salario mediano para cada habilidad requerida en puestos de ingeniero de datos
- Enfócate en puestos remotos con salarios especificados
- Incluye la frecuencia de la habilidad para identificar tanto el salario como la demanda
- ¿Por qué? Ayuda a identificar qué habilidades ofrecen la mayor compensación, mostrando a la vez
  qué tan comunes son esas habilidades, lo que brinda un panorama más completo para priorizar el desarrollo de habilidades
*/


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),2) AS median_salary,
    COUNT(jpf.job_id) AS demand_skill
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE jpf.job_work_from_home = TRUE AND jpf.job_title_short = 'Data Engineer'
GROUP BY  sd.skills 
HAVING demand_skill > 100
ORDER BY median_salary DESC LIMIT 20;

/*
Aquí tienes un desglose de las habilidades mejor pagadas para ingenieros de datos (remotos):

Hallazgos clave:
- Rust lidera como la habilidad mejor pagada con un salario mediano de $210K (232 ofertas).
- Terraform y Golang empatan en el segundo lugar con $184K, destacando Terraform por su altísima demanda (3,248 ofertas frente a 912 de Golang).
- Otras habilidades notables que combinan salarios altos con demanda moderada a alta:
  - Spring: $175.5K de salario mediano (364 ofertas)
  - Neo4j: $170K de salario mediano (277 ofertas)
  - GDPR: $169.6K de salario mediano (582 ofertas)
  - GraphQL: $167.5K de salario mediano (445 ofertas)
  - Kubernetes: $150.5K de salario mediano (4,202 ofertas)
- Herramientas de desarrollo backend y bases de datos como Mongo ($162.2K), FastAPI ($157.5K), Django ($155K) y TypeScript ($151K) superan la barrera de los $150K.
- A diferencia de otras listas con pocos datos, la mayoría de estas habilidades ya no son valores atípicos extremos y muestran una demanda sólida en el mercado.

┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_skill │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ golang     │      184000.0 │          912 │
│ terraform  │      184000.0 │         3248 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169615.5 │          582 │
│ zoom       │      168437.5 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ crystal    │      154223.5 │          129 │
│ atlassian  │      151500.0 │          249 │
│ c          │      151500.0 │          444 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ ruby       │      150000.0 │          736 │
│ css        │      150000.0 │          262 │
│ node       │      150000.0 │          179 │
└────────────┴───────────────┴──────────────┘

Conclusión:
Mientras que la habilidad mejor pagada (Rust) sigue siendo de nicho, tecnologías de infraestructura como Terraform y Kubernetes ofrecen el mejor equilibrio entre una compensación elevada ($150.5K - $184K) y una gran cantidad de oportunidades laborales.
*/
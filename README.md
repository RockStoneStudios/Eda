# 🔍 Análisis Exploratorio de Datos (EDA) con SQL: Analítica del Mercado Laboral

![Descripción general del proyecto EDA](diseño.jpeg)

Un proyecto de SQL que analiza el mercado laboral de ingenieros de datos utilizando datos reales de ofertas de empleo. Demuestra mi capacidad para **escribir SQL analítico de calidad de producción, diseñar consultas eficientes y convertir preguntas de negocio en ideas basadas en datos**.

---

## 🧾 Resumen Ejecutivo (Para Gerentes de Contratación)

- ✅ **Alcance del proyecto:** Construí **3 consultas analíticas** que responden preguntas clave sobre el mercado laboral de ingenieros de datos  
- ✅ **Modelado de datos:** Utilicé **uniones de múltiples tablas (joins)** entre tablas de hechos y dimensiones para extraer ideas  
- ✅ **Analítica:** Apliqué **agregaciones, filtrado y ordenamiento** para encontrar las mejores habilidades por demanda, salario y valor general  
- ✅ **Resultados:** Entregué **ideas accionables** sobre el dominio de SQL/Python, tendencias en la nube y patrones salariales

Si solo tienes un minuto, revisa estos:

1. [`01_top_demanded_skills.sql`](1_EDA/01_top_demanded_skills.sql) – análisis de demanda con joins de múltiples tablas  
2. [`02_top_paying_skills.sql`](1_EDA/02_top_paying_skills.sql) – análisis salarial con agregaciones  
3. [`03_optimal_skills.sql`](1_EDA/03_optimal_skills.sql) – consulta de optimización combinada de demanda/salario  

---

## 🧩 Problema y Contexto

Los analistas del mercado laboral necesitan responder preguntas como:

- 🎯 **Más demandadas:** *¿Cuáles son las habilidades más demandadas para los ingenieros de datos?*  
- 💰 **Mejor pagadas:** *¿Qué habilidades exigen los salarios más altos?*  
- ⚖️ **Mejor equilibrio:** *¿Cuál es el conjunto de habilidades óptimo que equilibra demanda y compensación?*

Este proyecto analiza un **almacén de datos (data warehouse)** construido usando un diseño de esquema en estrella (star schema). La estructura del almacén consiste en:

![Esquema del Data Warehouse](data_Warehouse.png)

- **Tabla de Hechos (Fact Table):** `job_postings_fact` - Tabla central que contiene los detalles de las ofertas de empleo (títulos de trabajo, ubicaciones, salarios, fechas, etc.)
- **Tablas de Dimensiones (Dimension Tables):** 
  - `company_dim` - Información de la empresa vinculada a las ofertas de empleo
  - `skills_dim` - Catálogo de habilidades con nombres y tipos de habilidades
- **Tabla Puente (Bridge Table):** `skills_job_dim` - Resuelve la relación de muchos a muchos entre ofertas de empleo y habilidades

Al consultar estas tablas interconectadas, extraje ideas sobre la demanda de habilidades, patrones salariales y combinaciones óptimas de habilidades para roles de ingeniería de datos.  

---

## 🧰 Stack Tecnológico

- 🐤 **Motor de Consultas:** DuckDB para consultas analíticas OLAP rápidas  
- 🧮 **Lenguaje:** SQL (estilo ANSI con funciones analíticas)  
- 📊 **Modelo de Datos:** Esquema en estrella con tablas de hechos + dimensiones + puente  
- 🛠️ **Desarrollo:** VS Code para edición de SQL + Terminal para DuckDB CLI  
- 📦 **Control de Versiones:** Git/GitHub para scripts SQL versionados  

---

## 📂 Estructura del Repositorio

```text
Eda/
├── 1_EDA/
│   ├── 01_top_demanded_skills.sql    # Consulta de análisis de demanda
│   ├── 02_top_paying_skills.sql      # Consulta de análisis salarial
│   └── 03_optimal_skills.sql         # Optimización combinada de demanda/salario
├── Lessons/
├── README.md                         # Estás aquí
├── data_Warehouse.png
├── diseño.jpeg
└── jobs.duckdb

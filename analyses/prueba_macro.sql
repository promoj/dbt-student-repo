SELECT * FROM {{ ref('dim_listings_cleaned')}}
WHERE 
{{no_empty_strings(ref('dim_listings_cleaned'))}}

-- En dbt studio no hace falta ejecutar manualmente dbt show ni compile
-- Utilizamos el preview ya que este: 
            -- interpreta el código jinja
            -- resuelve las macros y los ref()
            -- compila el código y genera el sql
            -- ejecuta la consulta en snowflake
            -- muestra los registros en results 
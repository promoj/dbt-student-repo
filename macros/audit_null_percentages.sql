    {% macro audit_null_percentages(model) %}

        {% set columns_query %}
            SELECT column_name
            FROM {{ ref(model).database }}.INFORMATION_SCHEMA.COLUMNS
            WHERE table_schema = UPPER('{{ ref(model).schema }}')
            AND table_name = UPPER('{{ ref(model).identifier }}')
            AND is_nullable = 'YES'
        {% endset %}

        {% set columns = run_query(columns_query) %}

        {% for column in columns.columns[0].values() %}
            {% set query %}
                SELECT ROUND(
                    100 * COUNT_IF({{ adapter.quote(column) }} IS NULL)
                    / NULLIF(COUNT(*),0),2
                ) FROM {{ ref(model) }}
            {% endset %}

            {% set results = run_query(query) %}

            {{ log( 

                "AUDIT | MODEL: " ~ model ~ 

                " | COLUMN: " ~ column ~ 

                " | NULL %: " ~ results.columns[0].values()[0], info = True 

            )}}       

        {% endfor %} 
    
    {% endmacro %}



    {% macro audit_row_counts(model_name) %}
        {% set query %}
            SELECT COUNT(*) AS total_rows
            FROM {{ ref(model_name) }}
        {% endset %}

        {% set results = run_query(query) %}
 
        {{ log( 

            "AUDIT | MODEL: " ~ model_name ~ 

            " | TOTAL ROWS: " ~ results.columns[0].values()[0], info = True 

        ) }} 
    {% endmacro%}
    {% macro audit_duplicate_keys(model, key) %} 

        {% set query %} 

            SELECT COUNT({{ adapter.quote(key) }}) - 

                COUNT(DISTINCT({{ adapter.quote(key) }})) AS duplicate_rows 

            FROM {{ ref(model) }} 

        {% endset %} 

        {% set results = run_query(query) %} 

        {{ log( 

            "AUDIT | MODEL: " ~ model ~ 

            " | KEY: " ~ key ~ 

            " | DUPLICATE ROWS: " ~ results.columns[0].values()[0], info = True 

        )}} 

{% endmacro %} 
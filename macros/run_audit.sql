    {% macro run_audit() %}

        {% for model in var('audit_models') %}
            {{ audit_row_counts(model.name) }}
            {{ audit_null_percentages(model.name) }}
            {{ audit_duplicate_keys(model.name, model.key) }}
        {% endfor%}
    
    {% endmacro %}
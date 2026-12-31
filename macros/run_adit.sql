    {% macro run_audit() %}

        {% for model in var('audit_models') %}
             
             {{ airbnb.audit_row_counts(model.name) }}
             {{ airbnb.audit_null_percentages(model.name) }}
             {{ airbnb.audit_duplicate_keys(model.name, model_key) }}
        {% endfor%}
    
    {% endmacro %}
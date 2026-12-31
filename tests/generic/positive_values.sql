{% test positive_values (model, colum_name)%}
SELECT * FROM {{ model }} WHERE {{ colum_name}} <= 0
{% endtest%}
-- Comprueba que todos los valores de la columna sean positivos.
-- Si encuentra algún valor menor o igual a 0, el test falla.S
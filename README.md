This is a Student Repository for the Udemy's Complete dbt Bootcamp. You can:

1) Either start a codespace and start using dbt right away
2) Or clone this repo with Visual Studio Code and follow the instructions to set up a local dbt environment.

Codespace setup:
<img width="930" height="435" alt="image" src="https://github.com/user-attachments/assets/d7e15ad5-6df6-4651-895a-ea382c4da79c" />

_Note: You don't need to create/activate a virtualenv in the Codespace. Everything has been set up for you._

Have fun! :)  



# Tipos de tests en dbt

Los **tests de dbt** sirven para comprobar que los datos cumplen ciertas condiciones. En general, **si la consulta del test devuelve filas, el test falla**; si no devuelve ninguna, pasa.

## 1. Tests genéricos

Son tests reutilizables que se configuran normalmente en un archivo YAML del proyecto.

dbt incluye cuatro tests genéricos básicos:

| Test | ¿Qué comprueba? |
|---|---|
| `not_null` | Que una columna no contenga valores `NULL`. |
| `unique` | Que no haya valores repetidos en una columna. |
| `accepted_values` | Que los valores pertenezcan a una lista permitida. |
| `relationships` | Que los valores tengan correspondencia en otra tabla o modelo. |

**Ejemplo en un YAML:**

```yaml
models:
  - name: dim_clientes
    columns:
      - name: id_cliente
        data_tests:
          - not_null
          - unique
      - name: estado
        data_tests:
          - accepted_values:
              arguments:
                values: ['ACTIVO', 'INACTIVO']
```

Aquí se comprueba que `id_cliente` no sea nulo ni esté duplicado y que `estado` solo tenga los valores indicados.

> Nota: la sintaxis `arguments:` corresponde a versiones recientes de dbt. En proyectos antiguos puede aparecer `values:` directamente bajo `accepted_values`.

## 2. Tests genéricos personalizados

Son tests reutilizables creados por nosotros cuando los tests básicos no cubren una validación.

**Ejemplo: `tests/generic/positive_values.sql`**

```sql
{% test positive_values(model, column_name) %}
    SELECT *
    FROM {{ model }}
    WHERE {{ column_name }} <= 0
{% endtest %}
```

Comprueba que los valores de una columna sean mayores que cero:

- `model`: modelo o tabla que se valida.
- `column_name`: columna que se comprueba.
- `WHERE ... <= 0`: devuelve los registros que incumplen la condición.

**Importante:** este archivo **no comprueba todas las tablas automáticamente**. Define el test, pero hay que indicar dónde usarlo, por ejemplo:

```yaml
models:
  - name: dim_productos
    columns:
      - name: precio
        data_tests:
          - positive_values
```

En este caso, comprueba la columna `precio` del modelo `dim_productos`.

Otros tests personalizados podrían validar que una fecha no sea futura o que una fecha de inicio sea anterior a una fecha de fin.

> Este test no detecta valores `NULL`. Si también deben estar prohibidos, añade `not_null`.

## 3. Tests singulares (*singular tests*)

Son consultas SQL específicas, normalmente guardadas directamente en la carpeta `tests/`. No necesitan definirse con `{% test %}` ni declararse en un YAML.

**Ejemplo: `tests/clientes_menores_edad.sql`**

```sql
SELECT *
FROM {{ ref('dim_clientes') }}
WHERE edad < 18
```

Comprueba que no haya clientes menores de 18 años en `dim_clientes`:

- Si devuelve registros, el test falla.
- Si no devuelve registros, el test pasa.

## 4. Diferencias principales

| Característica | Genérico | Singular |
|---|---|---|
| Reutilizable en distintos modelos | Sí | No directamente |
| Se define con `{% test %}` | Sí, si es personalizado | No |
| Se configura en YAML | Normalmente sí | No es necesario |
| Modelo que comprueba | Se indica al utilizarlo | Se referencia en su SQL |
| Permite SQL personalizado | Sí | Sí |

## 5. ¿Cómo se ejecutan?

Desde la terminal, en el proyecto dbt:

```bash
dbt test
```

Este comando ejecuta los tests seleccionados según la configuración del proyecto. También puedes ejecutar los tests de un modelo concreto:

```bash
dbt test --select dim_clientes
```

## Resumen

- **Genéricos básicos:** `not_null`, `unique`, `accepted_values` y `relationships`.
- **Genéricos personalizados:** validaciones reutilizables creadas por nosotros, como `positive_values`.
- **Singulares:** consultas SQL para validar una condición concreta.

**En nuestro ejemplo, `positive_values.sql` es un test genérico personalizado.** Solo se aplicará a los modelos y columnas donde lo configuremos.


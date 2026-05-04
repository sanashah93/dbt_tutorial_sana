{% test generic_non_negative(model, column_name) %}

{# keep test name the same as the file name for good code management #}

SELECT
    *
FROM
    {{ model }}
WHERE
    {{ column_name }} < 0

{% endtest %}
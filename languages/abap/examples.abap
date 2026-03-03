WRITE 'Hello, World!'.

DATA: name TYPE STRING.
name = 'ABAP'.
WRITE name.

PARAMETERS: p_input TYPE STRING.

IF p_input = 'Y'.
  WRITE 'You entered Y'.
ELSE.
  WRITE 'You entered something else'.
ENDIF.

* Loop
LOOP AT internal_table INTO work_area.
  WRITE work_area-field_name.
ENDLOOP.

* Function
FUNCTION calculate_sum.
  PARAMETERS: a TYPE I, b TYPE I.
  result = a + b.
ENDFUNCTION.

* Classes
CLASS calculator DEFINITION.
  PUBLIC SECTION.
    METHODS: add IMPORTING value1 TYPE I value2 TYPE I RETURNING value(result) TYPE I.
ENDCLASS.
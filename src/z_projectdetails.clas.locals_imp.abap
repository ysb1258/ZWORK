CLASS lcl_so_event_cons DEFINITION INHERITING FROM cl_abap_behavior_event_handler.
  PRIVATE SECTION.
  CONSTANTS:
    " this is a local name and does not come from the RAP BO
    co_changed_event TYPE string VALUE 'SLSORDCHN' ##NO_TEXT.

  METHODS:
    consume_changed FOR ENTITY EVENT changed_instances FOR ZrProjectdetails~Changed.

ENDCLASS.

CLASS lcl_so_event_cons IMPLEMENTATION.

 METHOD consume_changed.

 DATA: lv_json   TYPE string.

 lv_json = 'Tesr'.


 ENDMETHOD.
ENDCLASS.

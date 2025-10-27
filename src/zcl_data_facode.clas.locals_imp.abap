CLASS lhc_datafile DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.
    METHODS checkData FOR VALIDATE ON SAVE
      IMPORTING keys FOR dataFile~checkData.

ENDCLASS.


CLASS lhc_datafile IMPLEMENTATION.
  METHOD checkData.
    DATA msg TYPE string.

    READ ENTITIES OF zr_facode_upl IN LOCAL MODE
         ENTITY dataFile
         ALL FIELDS WITH CORRESPONDING #( keys )
         RESULT DATA(lt_dataFile).

    LOOP AT lt_dataFile ASSIGNING FIELD-SYMBOL(<f_data>).

      IF <f_data>-RcuhProj = abap_false AND <f_data>-UhFoCode IS INITIAL.
        msg = |UH FO Code cannot be blank.|.
      ENDIF.

      IF msg IS NOT INITIAL.
        APPEND VALUE #( %key      = <f_data>-%key
                        %is_draft = <f_data>-%is_draft ) TO failed-datafile.

        APPEND VALUE #( %key      = <f_data>-%key
                        %msg      = new_message_with_text( text     = |Error at line { <f_data>-Zindex }: { msg }|
                                                           severity = if_abap_behv_message=>severity-error )
                        %is_draft = <f_data>-%is_draft ) TO reported-datafile.
      ENDIF.

      CLEAR msg.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

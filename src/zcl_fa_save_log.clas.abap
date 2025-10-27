CLASS zcl_fa_save_log DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-DATA go_instance TYPE REF TO zcl_fa_save_log.

    CLASS-METHODS get_instance RETURNING VALUE(result) TYPE REF TO zcl_fa_save_log.

    TYPES tt_header TYPE STANDARD TABLE OF ztb_fa_cc WITH EMPTY KEY.

    METHODS additional_save IMPORTING it_create TYPE tt_header
                                      it_update TYPE tt_header
                                      it_delete TYPE tt_header.
ENDCLASS.



CLASS ZCL_FA_SAVE_LOG IMPLEMENTATION.


  METHOD additional_save.
    DATA lt_log TYPE STANDARD TABLE OF ztb_fa_cc_log.

    IF it_create IS NOT INITIAL.
      TRY.
          lt_log = VALUE #( FOR ls_crt IN it_create
                            ( uuid                  = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( )
                              type                  = 'C'
                              uh_fo_code            = ls_crt-uh_fo_code
                              uh_fo_name            = ls_crt-uh_fo_name
                              rcuh_fo_code          = ls_crt-rcuh_fo_code
                              rcuh_fo_name          = ls_crt-rcuh_fo_name
                              rcuh_discipline_code  = ls_crt-rcuh_discipline_code
                              notes                 = ls_crt-notes
                              Active                = ls_crt-Active
                              Status                = 'S'
                              message               = ls_crt-uuid
                              rcuh_proj             = ls_crt-rcuh_proj
                              created_by            = ls_crt-created_by
                              created_at            = ls_crt-created_at
                              local_last_changed_at = ls_crt-local_last_changed_at
                              local_last_changed_by = ls_crt-local_last_changed_by
                              last_changed_at       = ls_crt-last_changed_at ) ).
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.
    ENDIF.

*    IF it_update IS NOT INITIAL.
*
*      READ ENTITIES OF zr_tb_fa_cc
*           ENTITY CodeConversion
*           ALL FIELDS WITH VALUE #( FOR ls_update IN it_update
*                                    ( %key-Uuid = ls_update-uuid ) )
*           RESULT DATA(lt_update).

    LOOP AT it_update ASSIGNING FIELD-SYMBOL(<f_update>).

      APPEND VALUE #( uuid                  = xco_cp=>uuid( )->value
                      type                  = 'U'
                      uh_fo_code            = <f_update>-uh_fo_code
                      uh_fo_name            = <f_update>-uh_fo_name
                      rcuh_fo_code          = <f_update>-rcuh_fo_code
                      rcuh_fo_name          = <f_update>-rcuh_fo_name
                      rcuh_discipline_code  = <f_update>-rcuh_discipline_code
                      notes                 = <f_update>-notes
                      Active                = <f_update>-Active
                      Status                = 'S'
                      message               = <f_update>-uuid
                      rcuh_proj             = <f_update>-rcuh_proj
                      created_by            = <f_update>-created_by
                      created_at            = <f_update>-created_at
                      local_last_changed_at = <f_update>-local_last_changed_at
                      local_last_changed_by = <f_update>-local_last_changed_by
                      last_changed_at       = <f_update>-last_changed_at ) TO lt_log.

    ENDLOOP.

*      SELECT 'U'                     AS type,
*             a~uh_fo_code,
*             b~uh_fo_name,
*             b~rcuh_fo_code,
*             b~rcuh_fo_name,
*             b~rcuh_discipline_code,
*             b~notes,
*             b~Active,
*             b~Uuid,
*             b~rcuh_proj,
*             b~created_by,
*             b~created_at,
*             b~local_last_changed_at,
*             b~local_last_changed_by,
*             b~last_changed_at
*        FROM ztb_fa_cc WITH
*        PRIVILEGED ACCESS AS a
*               INNER JOIN
*                 @it_update AS b ON a~uuid = b~uuid
*        INTO CORRESPONDING FIELDS OF TABLE @lt_log.
*
*      LOOP AT lt_log ASSIGNING FIELD-SYMBOL(<f_log>).
*        TRY.
*            <f_log>-message = <f_log>-uuid.
*            CLEAR <f_log>-uuid. <f_log>-uuid = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
*          CATCH cx_uuid_error.
*            ASSERT 1 = 2.
*        ENDTRY.
*      ENDLOOP.

*    ENDIF.

    IF it_delete IS NOT INITIAL.
      TRY.
          lt_log = VALUE #( FOR ls_crt IN it_delete
                            ( uuid                  = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( )
                              type                  = 'D'
                              uh_fo_code            = ls_crt-uh_fo_code
                              uh_fo_name            = ls_crt-uh_fo_name
                              rcuh_fo_code          = ls_crt-rcuh_fo_code
                              rcuh_fo_name          = ls_crt-rcuh_fo_name
                              rcuh_discipline_code  = ls_crt-rcuh_discipline_code
                              notes                 = ls_crt-notes
                              Active                = ls_crt-Active
                              Status                = 'S'
                              message               = ls_crt-uuid
                              rcuh_proj             = ls_crt-rcuh_proj
                              created_by            = ls_crt-created_by
                              created_at            = ls_crt-created_at
                              local_last_changed_at = ls_crt-local_last_changed_at
                              local_last_changed_by = ls_crt-local_last_changed_by
                              last_changed_at       = ls_crt-last_changed_at ) ).
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.
    ENDIF.

    IF lt_log IS NOT INITIAL.
      MODIFY ztb_fa_cc_log FROM TABLE @lt_log.
    ENDIF.
  ENDMETHOD.


  METHOD get_instance.
    IF go_instance IS NOT BOUND.
      go_instance = NEW #( ).
    ENDIF.
    result = go_instance.
  ENDMETHOD.
ENDCLASS.

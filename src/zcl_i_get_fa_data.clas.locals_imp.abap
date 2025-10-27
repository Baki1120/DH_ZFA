CLASS lhc_ZI_GET_FA_DATA DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR FiscalAdmin RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR FiscalAdmin RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE FiscalAdmin.

    METHODS precheck_create FOR PRECHECK
      IMPORTING entities FOR CREATE FiscalAdmin.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE FiscalAdmin.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE FiscalAdmin.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE FiscalAdmin.

    METHODS read FOR READ
      IMPORTING keys FOR READ FiscalAdmin RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK FiscalAdmin.

ENDCLASS.


CLASS lhc_ZI_GET_FA_DATA IMPLEMENTATION.
  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

  METHOD precheck_create.
    LOOP AT entities INTO DATA(ls_entity).
      IF ls_entity-RcuhFoCode IS INITIAL.
        CONTINUE.
      ENDIF.

      SELECT SINGLE * FROM zr_tb_fa_cc
        WHERE RcuhFoCode = @ls_entity-RcuhFoCode
          AND Active     = 'X'
        INTO @DATA(ls_customer).
      IF sy-subrc <> 0.
        APPEND VALUE #( %key = ls_entity-%key ) TO failed-fiscaladmin.
        APPEND VALUE #(
            %key                = ls_entity-%key
            %element-RcuhFoCode = if_abap_behv=>mk-on
            %msg                = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                         text     = |FA { ls_entity-RcuhFoCode } does not exists| ) )
               TO reported-fiscaladmin.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD precheck_update.
    LOOP AT entities INTO DATA(ls_entity).
      IF ls_entity-RcuhFoCode IS INITIAL.
        CONTINUE.
      ENDIF.

      SELECT SINGLE * FROM zr_tb_fa_cc
        WHERE RcuhFoCode = @ls_entity-RcuhFoCode
          AND Active     = 'X'
        INTO @DATA(ls_customer).
      IF sy-subrc <> 0.
        APPEND VALUE #( %key = ls_entity-%key ) TO failed-fiscaladmin.
        APPEND VALUE #(
            %key                = ls_entity-%key
            %element-RcuhFoCode = if_abap_behv=>mk-on
            %msg                = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                         text     = |FA { ls_entity-RcuhFoCode } does not exists| ) )
               TO reported-fiscaladmin.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.

    READ ENTITIES OF zi_get_fa_data
        IN LOCAL MODE
        ENTITY FiscalAdmin
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_data).


    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<f_data>).
    ENDLOOP.



  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.
ENDCLASS.


CLASS lsc_ZI_GET_FA_DATA DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize          REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save              REDEFINITION.

    METHODS cleanup           REDEFINITION.

    METHODS cleanup_finalize  REDEFINITION.

ENDCLASS.


CLASS lsc_ZI_GET_FA_DATA IMPLEMENTATION.
  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.
ENDCLASS.

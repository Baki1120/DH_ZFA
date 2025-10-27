CLASS lsc_zr_tb_fa_cc DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.
    METHODS save_modified REDEFINITION.

ENDCLASS.


CLASS lsc_zr_tb_fa_cc IMPLEMENTATION.
  METHOD save_modified.
    DATA lt_create TYPE TABLE OF ztb_fa_cc WITH EMPTY KEY.
    DATA lt_update TYPE TABLE OF ztb_fa_cc WITH EMPTY KEY.
    DATA lt_delete TYPE TABLE OF ztb_fa_cc WITH EMPTY KEY.
    DATA lt_aws    TYPE TABLE OF ztb_fa_cc WITH EMPTY KEY.

    DATA o_ztb_fa_cc  TYPE ztb_fa_cc.
    DATA n_ztb_fa_cc  TYPE ztb_fa_cc.
    DATA changenumber TYPE if_chdo_object_tools_rel=>ty_cdchangenr.
    CONSTANTS cdoc_upd_object TYPE if_chdo_object_tools_rel=>ty_cdchngindh VALUE 'U'.
    DATA upd_ztb_fa_cc TYPE if_chdo_object_tools_rel=>ty_cdchngindh.

    lt_create = CORRESPONDING #( create-codeconversion MAPPING FROM ENTITY ).
    lt_update = CORRESPONDING #( update-codeconversion MAPPING FROM ENTITY ).
    lt_delete = CORRESPONDING #( delete-codeconversion MAPPING FROM ENTITY ).

    zcl_fa_save_log=>get_instance( )->additional_save( it_create = lt_create
                                                       it_update = lt_update
                                                       it_delete = lt_delete ).

    MOVE-CORRESPONDING lt_create TO lt_aws KEEPING TARGET LINES.
    MOVE-CORRESPONDING lt_update TO lt_aws KEEPING TARGET LINES.
    MOVE-CORRESPONDING lt_delete TO lt_aws KEEPING TARGET LINES.

    IF lt_aws IS NOT INITIAL.
      TRY.
          DATA(bgpf_process_name) = zbgpfcl_exe_send_fa=>run_via_bgpf_tx_uncontrolled( i_rap_bo_entity_key = lt_aws ).
        CATCH cx_bgmc.
          " handle exception
      ENDTRY.
    ENDIF.


    LOOP AT update-codeconversion INTO DATA(ls_codeconversion).

      READ ENTITIES OF zr_tb_fa_cc
           IN LOCAL MODE
           ENTITY CodeConversion
           ALL FIELDS WITH VALUE #( ( %key-Uuid = ls_codeconversion-Uuid ) )
           RESULT DATA(l_data).

      LOOP AT l_data ASSIGNING FIELD-SYMBOL(<f_data>).

        SELECT SINGLE *
          FROM ztb_fa_cc
          WITH
          PRIVILEGED ACCESS
          WHERE uuid = @<f_data>-Uuid
          INTO @DATA(ls_old_data).

        IF ls_codeconversion-%control-UhFoCode = 01.
          o_ztb_fa_cc-uh_fo_code = ls_old_data-uh_fo_code.
          n_ztb_fa_cc-uh_fo_code = <f_data>-UhFoCode.
        ENDIF.

        IF ls_codeconversion-%control-UhFoName = 01.
          o_ztb_fa_cc-uh_fo_name = ls_old_data-uh_fo_name.
          n_ztb_fa_cc-uh_fo_name = <f_data>-UhFoName.
        ENDIF.

        IF ls_codeconversion-%control-RcuhFoCode = 01.
          o_ztb_fa_cc-rcuh_fo_code = ls_old_data-rcuh_fo_code.
          n_ztb_fa_cc-rcuh_fo_code = <f_data>-RcuhFoCode.
        ENDIF.

        IF ls_codeconversion-%control-RcuhFoName = 01.
          o_ztb_fa_cc-rcuh_fo_name = ls_old_data-rcuh_fo_name.
          n_ztb_fa_cc-rcuh_fo_name = <f_data>-RcuhFoName.
        ENDIF.

        IF ls_codeconversion-%control-RcuhDisciplineCode = 01.
          o_ztb_fa_cc-rcuh_discipline_code = ls_old_data-rcuh_discipline_code.
          n_ztb_fa_cc-rcuh_discipline_code = <f_data>-RcuhDisciplineCode.
        ENDIF.

        IF ls_codeconversion-%control-notes = 01.
          o_ztb_fa_cc-notes = ls_old_data-notes.
          n_ztb_fa_cc-notes = <f_data>-notes.
        ENDIF.


        IF ls_codeconversion-%control-RcuhProject = 01.
          o_ztb_fa_cc-rcuh_proj = ls_old_data-rcuh_proj.
          n_ztb_fa_cc-rcuh_proj = <f_data>-RcuhProject.
        ENDIF.


        IF ls_codeconversion-%control-active = 01.
          o_ztb_fa_cc-active = ls_old_data-active.
          n_ztb_fa_cc-active = <f_data>-active.
        ENDIF.

        upd_ztb_fa_cc = 'U'.
        n_ztb_fa_cc-uuid = <f_data>-Uuid.
        o_ztb_fa_cc-uuid = ls_old_data-uuid.
        n_ztb_fa_cc-uuid_api    = <f_data>-UuidApi.
        o_ztb_fa_cc-uuid_api    = ls_old_data-uuid_api.

        CONVERT UTCLONG utclong_current( )
                INTO DATE FINAL(datlo)
                TIME FINAL(timlo)
                TIME ZONE xco_cp_time=>time_zone->user->value.

        TRY.
            zcl_zcdoc_obj_fa_chdo=>write( EXPORTING objectid                = CONV #( <f_data>-Uuid )
                                                    utime                   = timlo
                                                    udate                   = datlo
                                                    username                = xco_cp=>sy->user( )->name
                                                    object_change_indicator = cdoc_upd_object
                                                    o_ztb_fa_cc             = o_ztb_fa_cc
                                                    n_ztb_fa_cc             = n_ztb_fa_cc
                                                    upd_ztb_fa_cc           = upd_ztb_fa_cc
                                          IMPORTING changenumber            = changenumber ).
          CATCH cx_chdo_write_error.
        ENDTRY.

        CLEAR: o_ztb_fa_cc,
               n_ztb_fa_cc,
               ls_old_data.
      ENDLOOP.
    ENDLOOP.

    IF update-codeconversion IS NOT INITIAL.
      UPDATE ztb_fa_cc FROM TABLE @update-codeconversion
      INDICATORS SET STRUCTURE %control MAPPING FROM ENTITY.
    ENDIF.

    IF delete-codeconversion IS NOT INITIAL.
      LOOP AT delete-codeconversion INTO DATA(fa_delete).
        DELETE FROM ztb_fa_cc WHERE uuid = @fa_delete-Uuid.
        DELETE FROM ztb_fa_cc_d WHERE uuid = @fa_delete-Uuid.
      ENDLOOP.
    ENDIF.

  ENDMETHOD.
ENDCLASS.


CLASS lhc_zr_tb_fa_cc DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING
      REQUEST requested_authorizations FOR CodeConversion
      RESULT result.
    METHODS validateUhFoCode FOR VALIDATE ON SAVE
      IMPORTING keys FOR CodeConversion~validateUhFoCode.

    METHODS validateUhFoName FOR VALIDATE ON SAVE
      IMPORTING keys FOR CodeConversion~validateUhFoName.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR CodeConversion RESULT result.
    METHODS setactive FOR DETERMINE ON MODIFY
      IMPORTING keys FOR codeconversion~setactive.
    METHODS validateconnection FOR VALIDATE ON SAVE
      IMPORTING keys FOR codeconversion~validateconnection.

ENDCLASS.


CLASS lhc_zr_tb_fa_cc IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD validateUhFoCode.
    READ ENTITIES OF zr_tb_fa_cc
         IN LOCAL MODE
         ENTITY CodeConversion
         FIELDS ( UhFoCode RcuhProject RcuhFoCode )
         WITH CORRESPONDING #( keys )
         RESULT FINAL(lt_UhFoCode).

    LOOP AT lt_UhFoCode INTO FINAL(ls_UhFoCode).

      APPEND VALUE #( %tky        = ls_UhFoCode-%tky
                      %state_area = 'VALIDATE_UHCODE' ) TO reported-codeconversion.

      IF ls_UhFoCode-RcuhProject = abap_false.

        IF ls_uhfocode-UhFoCode IS INITIAL.
          APPEND VALUE #( %tky = ls_UhFoCode-%tky ) TO failed-codeconversion.

          APPEND VALUE #( %tky              = ls_UhFoCode-%tky
                          %state_area       = 'VALIDATE_UHCODE'
                          %msg              = new_message( id       = 'Z_FA_MSG'
                                                           number   = 001
                                                           severity = if_abap_behv_message=>severity-error )
                          %element-UhFoCode = if_abap_behv=>mk-on ) TO reported-codeconversion.
        ELSE.

          SELECT SINGLE COUNT( * ) FROM ztb_fa_cc
            WHERE rcuh_fo_code = @ls_UhFoCode-RcuhFoCode.

          IF sy-subrc = 0.
            APPEND VALUE #( %tky = ls_UhFoCode-%tky ) TO failed-codeconversion.

            APPEND VALUE #( %tky              = ls_UhFoCode-%tky
                            %state_area       = 'VALIDATE_UHCODE'
                            %msg              = new_message( id       = 'Z_FA_MSG'
                                                             number   = 004
                                                             v1       = ls_UhFoCode-RcuhFoCode
                                                             severity = if_abap_behv_message=>severity-error )
                            %element-UhFoCode = if_abap_behv=>mk-on ) TO reported-codeconversion.
          ENDIF.

        ENDIF.

      ELSE.

        IF ls_uhfocode-RcuhFoCode IS NOT INITIAL.

          SELECT SINGLE COUNT( * ) FROM ztb_fa_cc
            WHERE rcuh_fo_code = @ls_UhFoCode-RcuhFoCode.

          IF sy-subrc = 0.
            APPEND VALUE #( %tky = ls_UhFoCode-%tky ) TO failed-codeconversion.

            APPEND VALUE #( %tky              = ls_UhFoCode-%tky
                            %state_area       = 'VALIDATE_UHCODE'
                            %msg              = new_message( id       = 'Z_FA_MSG'
                                                             number   = 004
                                                             v1       = ls_UhFoCode-RcuhFoCode
                                                             severity = if_abap_behv_message=>severity-error )
                            %element-UhFoCode = if_abap_behv=>mk-on ) TO reported-codeconversion.
          ENDIF.

        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD validateUhFoName.
    READ ENTITIES OF zr_tb_fa_cc
         IN LOCAL MODE
         ENTITY CodeConversion
         FIELDS ( UhFoName RcuhProject )
         WITH CORRESPONDING #( keys )
         RESULT FINAL(lt_UhFoName).

    LOOP AT lt_UhFoName INTO FINAL(ls_UhFoName).
      APPEND VALUE #( %tky        = ls_UhFoName-%tky
                      %state_area = 'VALIDATE_UHNAME' ) TO reported-codeconversion.

      IF ls_UhFoName-RcuhProject = abap_false AND ls_UhFoName-UhFoName IS INITIAL.

        APPEND VALUE #( %tky = ls_UhFoName-%tky ) TO failed-codeconversion.

        APPEND VALUE #( %tky              = ls_UhFoName-%tky
                        %state_area       = 'VALIDATE_UHNAME'
                        %msg              = new_message( id       = 'Z_FA_MSG'
                                                         number   = 002
                                                         severity = if_abap_behv_message=>severity-error )
                        %element-UhFoName = if_abap_behv=>mk-on ) TO reported-codeconversion.

      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zr_tb_fa_cc IN LOCAL MODE
         ENTITY CodeConversion
         FIELDS ( UhFoCode Active RcuhProject ) WITH
         CORRESPONDING #( keys )
         RESULT FINAL(lt_header)
         FAILED failed.

    result = VALUE #(
        FOR ls_header IN lt_header
        ( %tky                      = ls_header-%tky
          %delete                   = if_abap_behv=>fc-o-disabled
          %field-UhFoCode           = COND #( WHEN ls_header-UhFoCode IS NOT INITIAL AND ls_header-RcuhProject = abap_false THEN
                                                if_abap_behv=>fc-f-read_only
                                              WHEN ls_header-Active = abap_true THEN
                                                if_abap_behv=>fc-f-unrestricted
                                              ELSE
                                                if_abap_behv=>fc-f-read_only  )
          %field-UhFoName           = COND #( WHEN ls_header-Active = abap_true
                                              THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only )
          %field-RcuhFoCode         = COND #( WHEN ls_header-Active = abap_true
                                              THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only )
          %field-RcuhFoName         = COND #( WHEN ls_header-Active = abap_true
                                              THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only )
          %field-Notes              = COND #( WHEN ls_header-Active = abap_true
                                              THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only )
          %field-RcuhDisciplineCode = COND #( WHEN ls_header-Active = abap_true
                                              THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only ) ) ).
  ENDMETHOD.

  METHOD setActive.
    READ ENTITIES OF zr_tb_fa_cc IN LOCAL MODE
         ENTITY CodeConversion
         FIELDS ( Active ) " means = active
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_data).

    " If Status is already set, do nothing
    DELETE lt_data WHERE Active IS NOT INITIAL.

    IF lt_data IS INITIAL.
      RETURN.
    ENDIF.

    MODIFY ENTITIES OF zr_tb_fa_cc IN LOCAL MODE
           ENTITY CodeConversion
           UPDATE FIELDS ( Active )
           WITH VALUE #( FOR ls_data IN lt_data
                         ( %tky   = ls_data-%tky
                           Active = 'X' ) ).
  ENDMETHOD.

  METHOD validateConnection.
    DATA ls_data_error TYPE zst_aws_upsert_table_error.
    DATA lt_data       TYPE TABLE FOR READ RESULT zr_tb_fa_cc\\CodeConversion.
    DATA lv_msg        TYPE string.

    TRY.
        FINAL(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                                    comm_scenario  = 'ZPI_CS_0002'
                                    service_id     = 'ZAWS_UPSERT_TABLE_MASTERS_REST'
                                    comm_system_id = 'AWS' ).

        FINAL(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination(
                                    i_destination = lo_destination ).

        FINAL(lo_request) = lo_http_client->get_http_request( ).

        lo_request->set_header_field( i_name  = 'x-api-key'
                                      i_value = 'U0FQOjo6WWlUNzU1aHpENWh6RERZVjl5NVlWOXk1NWh6Vk4=' ).

        lo_request->set_content_type( content_type = 'application/json' ).

        FINAL(lo_response) = lo_http_client->execute( i_method = if_web_http_client=>put ).
        FINAL(lv_results) = lo_response->get_text( ).
        FINAL(lv_status) = lo_response->get_status( ).

        IF lv_status-code <> 400 AND lv_status-code <> 200.

          xco_cp_json=>data->from_string( iv_string = lv_results )->apply(
              VALUE #( ( xco_cp_json=>transformation->boolean_to_abap_bool ) )
          )->write_to( ia_data = REF #( ls_data_error ) ).

          lv_msg = ls_data_error-message.

        ELSE.
          CLEAR lv_msg.
        ENDIF.

      CATCH cx_http_dest_provider_error INTO DATA(lo_provider).
        lv_msg = lo_provider->get_text( ).
      CATCH cx_web_http_client_error INTO DATA(lo_client).
        lv_msg = lo_client->get_text( ).
    ENDTRY.

    IF lv_msg IS NOT INITIAL.

      READ ENTITIES OF zr_tb_fa_cc
           IN LOCAL MODE
           ENTITY CodeConversion
           ALL FIELDS
           WITH CORRESPONDING #( keys )
           RESULT lt_data.

      LOOP AT lt_data INTO FINAL(ls_data).

        APPEND VALUE #( %tky        = ls_data-%tky
                        %state_area = 'VALIDATE_CONNECTION' ) TO reported-codeconversion.

        APPEND VALUE #( %tky = ls_data-%tky ) TO failed-codeconversion.

        APPEND VALUE #( %tky              = ls_data-%tky
                        %state_area       = 'VALIDATE_CONNECTION'
                        %msg              = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                   text     = lv_msg )
                        %element-UhFoCode = if_abap_behv=>mk-on
                        %element-UhFoName = if_abap_behv=>mk-on ) TO reported-codeconversion.

      ENDLOOP.

    ENDIF.
  ENDMETHOD.
ENDCLASS.

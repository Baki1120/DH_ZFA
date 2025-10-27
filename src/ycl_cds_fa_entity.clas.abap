CLASS ycl_cds_fa_entity DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
ENDCLASS.



CLASS YCL_CDS_FA_ENTITY IMPLEMENTATION.


  METHOD if_rap_query_provider~select.
    " filter
    DATA(lv_sql_filter) = io_request->get_filter( )->get_as_sql_string( ).

    " request data
    IF NOT io_request->is_data_requested( ).
      RETURN.
    ENDIF.

    " paging
    DATA(lv_offset) = io_request->get_paging( )->get_offset( ).
    DATA(lv_page_size) = io_request->get_paging( )->get_page_size( ).
    DATA(lv_max_rows) = COND #( WHEN lv_page_size = if_rap_query_paging=>page_size_unlimited
                                THEN 0
                                ELSE lv_page_size ).
    " sorting
    DATA(sort_elements) = io_request->get_sort_elements( ).
    DATA(lt_sort_criteria) = VALUE string_table(
                                       FOR sort_element IN sort_elements
                                       ( sort_element-element_name && COND #( WHEN sort_element-descending = abap_true
                                                                              THEN ` descending`
                                                                              ELSE ` ascending` ) ) ).
    DATA(lv_sort_string) = COND #( WHEN lt_sort_criteria IS INITIAL
                                   THEN `UHFOCODE`
                                   ELSE concat_lines_of( table = lt_sort_criteria
                                                         sep   = `, ` ) ).

    " select data
    SELECT RcuhFoCode,RcuhFoName FROM zr_tb_fa_cc
      WHERE (lv_sql_filter)
      AND Active = 'X'
      ORDER BY (lv_sort_string)
      INTO TABLE @DATA(lt_data)
           OFFSET @lv_offset
      UP TO @lv_max_rows ROWS.

    IF sy-subrc <> 0.
*      RAISE EXCEPTION TYPE zcl_cx_rap_gen_custom_entity
*        EXPORTING
*          textid   = VALUE scx_t100key( msgid = 'Z_FA_MSG'
*                                        msgno = 005
*                                        attr1 = lv_sql_filter )
*          previous = NEW /dmo/cx_agency( textid   = /dmo/cx_agency=>number_range_depleted
*                                      severity = if_abap_behv_message=>severity-warning ).
    ENDIF.


    TRY.
        " TODO: variable is assigned but never used (ABAP cleaner)
        DATA(ls_data) = lt_data[ 1 ].
      CATCH cx_root INTO DATA(exception).


*        RAISE EXCEPTION NEW zcl_cx_rap_gen_custom_entity( textid   = VALUE scx_t100key( msgid = 'Z_FA_MSG'
*                                                                                        msgno = 005
*                                                                                        attr1 = lv_sql_filter )
*                                                          previous = exception ).
*
*        " TODO: variable is assigned but never used (ABAP cleaner)
*        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).
*
*        DATA(exception_t100_key) = cl_message_helper=>get_latest_t100_exception( exception )->t100key.
*        RAISE EXCEPTION NEW zcl_cx_rap_gen_custom_entity( textid   = VALUE scx_t100key(
*                                                                               msgid = 'Z_FA_MSG'
*                                                                               msgno = 005
*                                                                               attr1 = lv_sql_filter )
*                                                          previous = exception ).
    ENDTRY.

    io_response->set_data( lt_data ).
    " request count
    IF io_request->is_total_numb_of_rec_requested( ).
      " select count
      SELECT COUNT( * ) FROM zr_tb_fa_cc
        WHERE (lv_sql_filter)
        INTO @DATA(lv__count).
      " fill response
      io_response->set_total_number_of_records( lv__count ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.

*CLASS lhc_zi_bal_conf_new_doc DEFINITION INHERITING FROM cl_abap_behavior_handler.
*  PRIVATE SECTION.
*
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      IMPORTING keys REQUEST requested_features FOR zi_bal_conf_new_doc RESULT result.
*
*    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
*      IMPORTING keys REQUEST requested_authorizations FOR zi_bal_conf_new_doc RESULT result.
*
*    METHODS zprint FOR MODIFY
*      IMPORTING keys FOR ACTION zi_bal_conf_new_doc~zprint RESULT result.
*
*    METHODS zsendmail FOR MODIFY
*      IMPORTING keys FOR ACTION zi_bal_conf_new_doc~zsendmail RESULT result.
*
*ENDCLASS.
*
*CLASS lhc_zi_bal_conf_new_doc IMPLEMENTATION.
*
*  METHOD get_instance_features.
*  ENDMETHOD.
*
*  METHOD get_instance_authorizations.
*  ENDMETHOD.
*
*  METHOD zprint.
*  ENDMETHOD.
*
*  METHOD zsendmail.
*  ENDMETHOD.
*
*ENDCLASS.
*
*CLASS lsc_zi_bal_conf_new DEFINITION INHERITING FROM cl_abap_behavior_saver.
*  PROTECTED SECTION.
*
*    METHODS save_modified REDEFINITION.
*
*    METHODS cleanup_finalize REDEFINITION.
*
*ENDCLASS.
*
*CLASS lsc_zi_bal_conf_new IMPLEMENTATION.
*
*  METHOD save_modified.
*  ENDMETHOD.
*
*  METHOD cleanup_finalize.
*  ENDMETHOD.
*
*ENDCLASS.


CLASS lsc_zi_bal_conf_new DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_bal_conf_new IMPLEMENTATION.

  METHOD save_modified.
  DATA lo_pfd TYPE REF TO zcl_bal_conf_new.  "<-write your class name
    DATA wa_data TYPE zdb_bal_conf.  "<-write your table name
    CREATE OBJECT lo_pfd.

    IF update-zi_bal_conf_new_doc IS NOT INITIAL."<-write your interface name

      LOOP AT update-zi_bal_conf_new_doc INTO DATA(ls_data)."<-write your interface name

        DATA(new) = NEW zbg_bal_conf_new( iv_comp = ls_data-CompanyCode iv_bill = ls_data-Customer  iv_datee = ls_data-PostingDateee  iv_m_ind = ls_data-m_ind ).
"<-write your background process class

        DATA background_process TYPE REF TO if_bgmc_process_single_op.
       TRY.


            background_process = cl_bgmc_process_factory=>get_default( )->create( ).

            background_process->set_operation_tx_uncontrolled( new ).

*            IF ls_data-m_ind EQ 'X'.
**                 MOVE-CORRESPONDING ls_data TO wa_data.
*              wa_data-Customer   = ls_data-Customer.
*             wa_data-CompanyCode  = ls_data-CompanyCode.
*             wa_data-PostingDate  = ls_data-PostingDate.
*              wa_data-base64 = ls_data-base64.
*              wa_data-m_ind    = ls_data-m_ind.
*              MODIFY ztb_balance_conf FROM @wa_data.  "<-write your table name
*            ENDIF.

            background_process->save_for_execution( ).

          CATCH cx_bgmc INTO DATA(exception).
            DATA(lv_text) = exception->get_text( ).

            "handle exception
        ENDTRY.

      ENDLOOP.
    ENDIF.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_bal_conf_new_doc DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_bal_conf_new_doc RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_bal_conf_new_doc RESULT result.

    METHODS zprint FOR MODIFY
      IMPORTING keys FOR ACTION zi_bal_conf_new_doc~zprint RESULT result.

    METHODS zsendmail FOR MODIFY
      IMPORTING keys FOR ACTION zi_bal_conf_new_doc~zsendmail RESULT result.

ENDCLASS.

CLASS lhc_zi_bal_conf_new_doc IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD zprint.
   DATA lv_id    TYPE zdb_bal_conf-postingdateee.

  DATA lo_pfd TYPE REF TO zcl_bal_conf_new. "<-write your logic class


  CREATE OBJECT lo_pfd.

    READ ENTITIES OF zi_bal_conf_new IN LOCAL MODE "<-write your interface name
           ENTITY zi_bal_conf_new_doc   "<-write your interface name
          ALL FIELDS WITH CORRESPONDING #( keys )
          RESULT DATA(lt_result).

 READ TABLE keys INTO DATA(ls_key) INDEX 1.

    IF sy-subrc = 0.
      lv_id = ls_key-%param-postingdateee.

    ENDIF.

              CREATE OBJECT lo_pfd
              expoRTING
              iv_datee = lv_id.

    LOOP AT lt_result INTO DATA(lw_result).

      DATA : update_lines TYPE TABLE FOR UPDATE  zi_bal_conf_new,   "<-write your interface name
             update_line  TYPE STRUCTURE FOR UPDATE  zi_bal_conf_new.   "<-write your interface name

      update_line-%tky                   = lw_result-%tky.
      update_line-base64                 = 'A'.
            update_line-postingdateee                 = lv_id.


      IF update_line-base64 IS NOT INITIAL.

        APPEND update_line TO update_lines.

        MODIFY ENTITIES OF  zi_bal_conf_new IN LOCAL MODE    "<-write your interface name
         ENTITY zi_bal_conf_new_doc   "<-write your interface behaviour definition name
           UPDATE
           FIELDS ( base64  PostingDateee )
           WITH update_lines
         REPORTED reported
         FAILED failed
         MAPPED mapped.

        READ ENTITIES OF zi_bal_conf_new IN LOCAL MODE  ENTITY zi_bal_conf_new_doc "<-write your interface name and behaviour definition name
            ALL FIELDS WITH CORRESPONDING #( lt_result ) RESULT DATA(lt_final).

        result =  VALUE #( FOR  lw_final IN  lt_final ( %tky = lw_final-%tky
         %param = lw_final  )  ).

        APPEND VALUE #( %tky = keys[ 1 ]-%tky
                        %msg = new_message_with_text(
                        severity = if_abap_behv_message=>severity-success
                        text = 'PDF Generated!, Please Wait for 30 Sec' )
                         ) TO reported-zi_bal_conf_new_doc.    "<-write your interface behaviour definition name

      ELSE.

      ENDIF.
    ENDLOOP.

  ENDMETHOD.

  METHOD zsendmail.
  DATA: lt_update TYPE TABLE FOR UPDATE zi_bal_conf_new,
        ls_update TYPE STRUCTURE FOR UPDATE zi_bal_conf_new.

  READ ENTITIES OF zi_bal_conf_new IN LOCAL MODE
    ENTITY zi_bal_conf_new_doc
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_data).

  LOOP AT lt_data INTO DATA(ls_data).

    CLEAR ls_update.

    ls_update-%tky  = ls_data-%tky.
    ls_update-m_ind = abap_true.

    APPEND ls_update TO lt_update.


  ENDLOOP.

  MODIFY ENTITIES OF zi_bal_conf_new IN LOCAL MODE
    ENTITY zi_bal_conf_new_doc
    UPDATE FIELDS ( m_ind )
    WITH lt_update
    REPORTED reported
    FAILED failed.

  APPEND VALUE #(
    %tky = keys[ 1 ]-%tky
    %msg = new_message_with_text(
              severity = if_abap_behv_message=>severity-success
              text     = 'Mail request submited successfully'
           )
  ) TO reported-zi_bal_conf_new_doc.

  ENDMETHOD.

ENDCLASS.

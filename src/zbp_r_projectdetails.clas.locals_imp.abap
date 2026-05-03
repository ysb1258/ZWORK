CLASS lhc_zrprojectdetails DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zrprojectdetails RESULT result.



    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zrprojectdetails RESULT result.

    METHODS deductdiscount FOR MODIFY
      IMPORTING keys FOR ACTION zrprojectdetails~deductdiscount RESULT result.

    METHODS recalctotprice FOR MODIFY
      IMPORTING keys FOR ACTION zrprojectdetails~recalctotprice.

*          METHODS FetchData FOR MODIFY
*      IMPORTING keys FOR ACTION zrprojectdetails~FetchData.

    METHODS calculate_amount FOR DETERMINE ON SAVE
      IMPORTING keys FOR zrprojectdetails~calculate_amount.



ENDCLASS.

CLASS lhc_zrprojectdetails IMPLEMENTATION.

  METHOD get_instance_features.


  DATA: lv_user TYPE string.
   lv_user = sy-uname.

   READ ENTITIES OF zr_projectdetails IN LOCAL MODE
      ENTITY ZrProjectdetails
        FIELDS ( Amount )
        WITH CORRESPONDING #( keys )
      RESULT DATA(travels)
      FAILED failed.

    " evaluate the conditions, set the operation state, and set result parameter
    result = VALUE #( FOR travel IN travels
                      ( %tky                   = travel-%tky
*
*                        %features-%update      = COND #( WHEN travel-OverallStatus = travel_status-accepted
*                                                        THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled   )
*                        %features-%delete      = COND #( WHEN travel-OverallStatus = travel_status-open
*                                                        THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled   )
                       %action-Edit           = COND #( WHEN lv_user  = 'CB9980000010'
                                                         THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled  )
*                      %features-acceptTravel   = COND #( WHEN travel-OverallStatus = travel_status-accepted
*                                                          THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled   )
*                        %action-rejectTravel   = COND #( WHEN travel-OverallStatus = travel_status-rejected
*                                                          THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled   )
*                        %action-deductDiscount = COND #( WHEN travel-OverallStatus = travel_status-open
*                                                          THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled   )
                    ) ).
  ENDMETHOD.


  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD deductdiscount.
  ENDMETHOD.

  METHOD recalctotprice.
  ENDMETHOD.

  METHOD calculate_amount.
LOOP AT keys INTO DATA(ls_key).

DATA: ls_prev TYPE zr_projectdetails.

    READ ENTITIES OF zr_projectdetails IN LOCAL MODE
      ENTITY ZrProjectdetails
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_proj).
     LOOP AT lt_proj ASSIGNING FIELD-SYMBOL(<ls_proj>).
********* ****************************************************************
         SELECT SINGLE *
      FROM zr_projectdetails
      WHERE autoincrementnum = @<ls_proj>-autoincrementnum
      INTO @ls_prev.

    DATA(lv_changed) = abap_false.
    DATA:lt_remark_strings TYPE string_table.

    IF <ls_proj>-Qty <> ls_prev-Qty.
      lv_changed = abap_true.

    ENDIF.

    IF <ls_proj>-UnitPrice <> ls_prev-UnitPrice.
      lv_changed = abap_true.
    ENDIF.

    "If no changes → continue to next row
    IF lv_changed = abap_false.
      CONTINUE.
    ENDIF.

**************************************************************
DATA(lv_num) = CONV i( ls_prev-Version+1 ).
lv_num = lv_num + 1.
ls_prev-Version = |V{ lv_num }|.
****************************************************************
"******** CALCULATE AMOUNT ********
      <ls_proj>-Amount = <ls_proj>-Unitprice * <ls_proj>-Qty.
"******** UPDATE ENTITY ********
      MODIFY ENTITIES OF zr_projectdetails IN LOCAL MODE
        ENTITY ZrProjectdetails
        UPDATE SET FIELDS WITH VALUE #(
          (
            %tky     = <ls_proj>-%tky
            Amount   = <ls_proj>-Amount
             Version = ls_prev-Version
          )
        )
        REPORTED DATA(update_reported).

         DATA : lv_uuid TYPE sysuuid_x16.
  TRY.
    lv_uuid = cl_system_uuid=>create_uuid_x16_static( ).
  CATCH cx_uuid_error INTO DATA(lx_uuid).
    " mark as failed or skip this record
    CONTINUE.
  ENDTRY.




MODIFY ENTITIES OF zr_projectdetails IN LOCAL MODE
  ENTITY ZrProjectdetails
    CREATE BY \_Versionlogs FROM VALUE #(
      (
        autoincrementnum = ls_key-autoincrementnum
        project          = ls_key-project
        wbselement       = ls_key-wbselement


        %target = VALUE #(
          (
            %cid                  = |CID_{ sy-tabix }|
            AutoincrementnumChild = lv_uuid
            project               = ls_key-project
            wbselement            = ls_key-wbselement
            autoincrementnum      = ls_key-autoincrementnum
            srtucture             = <ls_proj>-Srtucture
            boqheader             = <ls_proj>-Boqheader
            Version               = ls_prev-Version
            Qty                   = <ls_proj>-Qty
            Unitprice             = <ls_proj>-Unitprice
            Amount                = <ls_proj>-Amount
            Headerdes             = <ls_proj>-Headerdes
             Itemdes             = <ls_proj>-Itemdes

            %control = VALUE #(
              autoincrementnumchild = if_abap_behv=>mk-on
              autoincrementnum      = if_abap_behv=>mk-on
              project               = if_abap_behv=>mk-on
              wbselement            = if_abap_behv=>mk-on
              srtucture             = if_abap_behv=>mk-on
              boqheader             = if_abap_behv=>mk-on
              Version               = if_abap_behv=>mk-on
              Qty                   = if_abap_behv=>mk-on
            Unitprice               = if_abap_behv=>mk-on
            Amount                  = if_abap_behv=>mk-on
             Headerdes              = if_abap_behv=>mk-on
             Itemdes                = if_abap_behv=>mk-on
            )
          )
        )
      )
    )
  MAPPED   DATA(lt_mapped)
  FAILED   DATA(lt_failed)
  REPORTED DATA(lt_reported).


ENDLOOP.
  ENDLOOP.

  ENDMETHOD.

*  METHOD calculate_amount.
*
*
*LOOP AT keys INTO DATA(ls_key).
*
* DATA : lv_uuid TYPE sysuuid_x16.
*  TRY.
*    lv_uuid = cl_system_uuid=>create_uuid_x16_static( ).
*  CATCH cx_uuid_error INTO DATA(lx_uuid).
*    " mark as failed or skip this record
*    CONTINUE.
*  ENDTRY.
*
*
*
*
*MODIFY ENTITIES OF zr_projectdetails IN LOCAL MODE
*  ENTITY ZrProjectdetails
*    CREATE BY \_Versionlogs FROM VALUE #(
*      (
*        autoincrementnum = ls_key-autoincrementnum
*        project          = ls_key-project
*        wbselement       = ls_key-wbselement
*
*        %target = VALUE #(
*          (
*            %cid                  = |CID_{ sy-tabix }|
*            AutoincrementnumChild = lv_uuid
*            project               = ls_key-project
*            wbselement            = ls_key-wbselement
*            autoincrementnum      = ls_key-autoincrementnum
*            srtucture             = 'Test1'
*            boqheader             = 'Test1'
*
*            %control = VALUE #(
*              autoincrementnumchild = if_abap_behv=>mk-on
*              autoincrementnum      = if_abap_behv=>mk-on
*              project               = if_abap_behv=>mk-on
*              wbselement            = if_abap_behv=>mk-on
*              srtucture             = if_abap_behv=>mk-on
*              boqheader             = if_abap_behv=>mk-on
*            )
*          )
*        )
*      )
*    )
*  MAPPED   DATA(lt_mapped)
*  FAILED   DATA(lt_failed)
*  REPORTED DATA(lt_reported).
*
*
*
*ENDLOOP.
*
*
*
*ENDMETHOD.


ENDCLASS.

CLASS lsc_zr_projectdetails DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.



CLASS lsc_zr_projectdetails IMPLEMENTATION.

  METHOD save_modified.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.

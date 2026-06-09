
CLASS zbg_gar_job_card DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_bgmc_operation .
    INTERFACES if_bgmc_op_single_tx_uncontr .
    INTERFACES if_serializable_object .

    METHODS constructor
      IMPORTING
        iv_bill      TYPE zsd_char
        iv_item      TYPE zdb_gar_job_card-salesorderitem
        iv_m_ind     TYPE abap_boolean
        iv_matbomvar TYPE zdb_gar_job_card-materialbomvarient.



  PROTECTED SECTION.
    DATA : im_bill      TYPE zsd_char,
           im_item      TYPE zdb_gar_job_card-salesorderitem,
           im_ind       TYPE abap_boolean,
           im_matbomvar TYPE zdb_gar_job_card-materialbomvarient.


    METHODS modify
      RAISING
        cx_bgmc_operation.
  PRIVATE SECTION.
ENDCLASS.



CLASS zbg_gar_job_card IMPLEMENTATION.


  METHOD constructor.
    im_bill = iv_bill.
    im_item = iv_item.
    im_ind  = iv_m_ind.
    im_matbomvar = iv_matbomvar.

  ENDMETHOD.


  METHOD if_bgmc_op_single_tx_uncontr~execute.
    modify( ).
  ENDMETHOD.


  METHOD modify.
    DATA : wa_data TYPE zdb_gar_job_card.  "<-write your table name
    DATA :lv_pdftest TYPE string.
    DATA lo_pfd TYPE REF TO zcl_gar_job_card.  "<-write your logic class

    CREATE OBJECT lo_pfd
      EXPORTING
        iv_matbomvar = im_matbomvar.

    lo_pfd->get_pdf_64( EXPORTING io_salesorder = im_bill io_salesorderitem = im_item RECEIVING pdf_64 = DATA(pdf_64) ).


    wa_data-salesorder    = im_bill.
    wa_data-salesorderitem = im_item.
    wa_data-materialbomvarient = im_matbomvar.
    wa_data-base64 = pdf_64.
    wa_data-m_ind    = im_ind.

    MODIFY zdb_gar_job_card FROM @wa_data.  "<-write your table name

  ENDMETHOD.
ENDCLASS.

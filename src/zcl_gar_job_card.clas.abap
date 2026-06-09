 CLASS zcl_gar_job_card DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

   PUBLIC SECTION.

     METHODS get_pdf_64
       IMPORTING
         VALUE(io_salesorder) TYPE i_salesorderitem-SalesOrder
         VALUE(io_salesorderitem) TYPE i_salesorderitem-SalesOrderItem
       RETURNING
         VALUE(pdf_64)            TYPE string.

     CLASS-METHODS sanitize_text
       IMPORTING iv_text        TYPE string
       RETURNING VALUE(rv_text) TYPE string.

     METHODS num2words
       IMPORTING
         iv_num          TYPE string
         iv_major        TYPE string
         iv_minor        TYPE string
         iv_top_call     TYPE abap_bool DEFAULT abap_true
       RETURNING
         VALUE(rv_words) TYPE string.

     METHODS escape_xml
       IMPORTING
         iv_in         TYPE any
       RETURNING
         VALUE(rv_out) TYPE string.

     METHODS constructor
       IMPORTING
         iv_matbomvar TYPE zdb_gar_job_card-materialbomvarient OPTIONAL.

   PRIVATE SECTION.

     METHODS build_xml
       IMPORTING
          VALUE(io_salesorder) TYPE i_salesorderitem-SalesOrder
         VALUE(io_salesorderitem) TYPE i_salesorderitem-SalesOrderItem
       RETURNING
         VALUE(rv_xml)            TYPE string.

     DATA mv_matbomvar TYPE zdb_gar_job_card-materialbomvarient.


 ENDCLASS.



 CLASS zcl_gar_job_card IMPLEMENTATION.

   METHOD constructor.

     mv_matbomvar = iv_matbomvar.

   ENDMETHOD.


   METHOD get_pdf_64.

     DATA(lv_xml) = build_xml(
                       io_salesorder = io_salesorder
                       io_salesorderitem = io_salesorderitem ).



     CALL METHOD zadobe_call=>getpdf
       EXPORTING
         template = 'ZSD_PRO_FORMA/ZSD_PRO_FORMA'
         xmldata  = lv_xml
       RECEIVING
         result   = DATA(lv_result).

     IF lv_result IS NOT INITIAL.
       pdf_64 = lv_result.
     ENDIF.

   ENDMETHOD.




   METHOD build_xml.




   ENDMETHOD.

   METHOD num2words.

     TYPES: BEGIN OF ty_map,
              num  TYPE i,
              word TYPE string,
            END OF ty_map.

     DATA: lt_map TYPE STANDARD TABLE OF ty_map,
           ls_map TYPE ty_map.

     DATA: lv_int  TYPE i,
           lv_dec  TYPE i,
           lv_inp1 TYPE string,
           lv_inp2 TYPE string.

     DATA: lv_result TYPE string,
           lv_decres TYPE string.

     IF iv_num IS INITIAL.
       RETURN.
     ENDIF.

     lt_map = VALUE #(
       ( num = 0  word = 'Zero' )
       ( num = 1  word = 'One' )
       ( num = 2  word = 'Two' )
       ( num = 3  word = 'Three' )
       ( num = 4  word = 'Four' )
       ( num = 5  word = 'Five' )
       ( num = 6  word = 'Six' )
       ( num = 7  word = 'Seven' )
       ( num = 8  word = 'Eight' )
       ( num = 9  word = 'Nine' )
       ( num = 10 word = 'Ten' )
       ( num = 11 word = 'Eleven' )
       ( num = 12 word = 'Twelve' )
       ( num = 13 word = 'Thirteen' )
       ( num = 14 word = 'Fourteen' )
       ( num = 15 word = 'Fifteen' )
       ( num = 16 word = 'Sixteen' )
       ( num = 17 word = 'Seventeen' )
       ( num = 18 word = 'Eighteen' )
       ( num = 19 word = 'Nineteen' )
       ( num = 20 word = 'Twenty' )
       ( num = 30 word = 'Thirty' )
       ( num = 40 word = 'Forty' )
       ( num = 50 word = 'Fifty' )
       ( num = 60 word = 'Sixty' )
       ( num = 70 word = 'Seventy' )
       ( num = 80 word = 'Eighty' )
       ( num = 90 word = 'Ninety' )
     ).

     SPLIT iv_num AT '.' INTO lv_inp1 lv_inp2.
     lv_int = lv_inp1.
     IF lv_inp2 IS NOT INITIAL.
       lv_dec = lv_inp2.
     ENDIF.

     " ---- INTEGER PART ----
     IF lv_int < 20.
       READ TABLE lt_map INTO ls_map WITH KEY num = lv_int.
       lv_result = ls_map-word.

     ELSEIF lv_int < 100.
       READ TABLE lt_map INTO ls_map WITH KEY num = ( lv_int DIV 10 ) * 10.
       lv_result = ls_map-word.
       IF lv_int MOD 10 > 0.
         READ TABLE lt_map INTO ls_map WITH KEY num = lv_int MOD 10.
         lv_result = |{ lv_result } { ls_map-word }|.
       ENDIF.

     ELSEIF lv_int < 1000.
       lv_result =
         num2words( iv_num = |{ lv_int DIV 100 }|
                    iv_major = iv_major
                    iv_minor = iv_minor
                    iv_top_call = abap_false )
         && ' Hundred'.

       IF lv_int MOD 100 > 0.
         lv_result = |{ lv_result } |
           && num2words( iv_num = |{ lv_int MOD 100 }|
                         iv_major = iv_major
                         iv_minor = iv_minor
                         iv_top_call = abap_false ).
       ENDIF.

     ELSEIF lv_int < 1000000. " < 1 Million
       lv_result =
         num2words( iv_num = |{ lv_int DIV 1000 }|
                    iv_major = iv_major
                    iv_minor = iv_minor
                    iv_top_call = abap_false )
         && ' Thousand'.

       IF lv_int MOD 1000 > 0.
         lv_result = |{ lv_result } |
           && num2words( iv_num = |{ lv_int MOD 1000 }|
                         iv_major = iv_major
                         iv_minor = iv_minor
                         iv_top_call = abap_false ).
       ENDIF.

     ELSEIF lv_int < 1000000000. " < 1 Billion
       lv_result =
         num2words( iv_num = |{ lv_int DIV 1000000 }|
                    iv_major = iv_major
                    iv_minor = iv_minor
                    iv_top_call = abap_false )
         && ' Million'.

       IF lv_int MOD 1000000 > 0.
         lv_result = |{ lv_result } |
           && num2words( iv_num = |{ lv_int MOD 1000000 }|
                         iv_major = iv_major
                         iv_minor = iv_minor
                         iv_top_call = abap_false ).
       ENDIF.

     ELSE. " >= 1 Billion
       lv_result =
         num2words( iv_num = |{ lv_int DIV 1000000000 }|
                    iv_major = iv_major
                    iv_minor = iv_minor
                    iv_top_call = abap_false )
         && ' Billion'.

       IF lv_int MOD 1000000000 > 0.
         lv_result = |{ lv_result } |
           && num2words( iv_num = |{ lv_int MOD 1000000000 }|
                         iv_major = iv_major
                         iv_minor = iv_minor
                         iv_top_call = abap_false ).
       ENDIF.
     ENDIF.


     " ---- APPEND CURRENCY ONLY ONCE ----
     rv_words = lv_result.

     IF iv_top_call = abap_true.
       IF lv_dec > 0.
         lv_decres =
           num2words(
             iv_num      = |{ lv_dec }|
             iv_major    = iv_major
             iv_minor    = iv_minor
             iv_top_call = abap_false
           ).
         rv_words = |{ rv_words } { iv_major } AND { lv_decres } { iv_minor } ONLY|.
       ELSE.
         rv_words = |{ rv_words } { iv_major } ONLY|.
       ENDIF.
     ENDIF.

     CONDENSE rv_words.
     TRANSLATE rv_words TO UPPER CASE.

   ENDMETHOD.
        METHOD escape_xml.

     rv_out = CONV string( iv_in ).

     " Normalize NBSP copied from PDF (PASTE NBSP BETWEEN QUOTES)
     REPLACE ALL OCCURRENCES OF ' ' IN rv_out WITH space.

     " Escape XML special characters ONLY
     REPLACE ALL OCCURRENCES OF '&'   IN rv_out WITH '&amp;'.
     REPLACE ALL OCCURRENCES OF '<'   IN rv_out WITH '&lt;'.
     REPLACE ALL OCCURRENCES OF '>'   IN rv_out WITH '&gt;'.
     REPLACE ALL OCCURRENCES OF '"'   IN rv_out WITH '&quot;'.
     REPLACE ALL OCCURRENCES OF ''''  IN rv_out WITH '&apos;'.

   ENDMETHOD.

   METHOD sanitize_text.

     CONSTANTS c_nbsp TYPE string VALUE ' '.  " ← NBSP pasted here

     rv_text = iv_text.

     REPLACE ALL OCCURRENCES OF c_nbsp IN rv_text WITH space.

     rv_text = escape(
                 val    = rv_text
                 format = cl_abap_format=>e_xml_text ).

     REPLACE ALL OCCURRENCES OF '&#160;' IN rv_text WITH space.

     REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>cr_lf
       IN rv_text WITH space.
     REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>newline
       IN rv_text WITH space.

     CONDENSE rv_text.

   ENDMETHOD.




 ENDCLASS.

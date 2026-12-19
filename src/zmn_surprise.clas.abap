CLASS zmn_surprise DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  methods main.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zmn_surprise IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  do 12 times.
  out->write( lcl_j19=>g15( g34 = sy-index ) ).
  enddo.
  ENDMETHOD.
  METHOD main.
  do 12 times.
   data(g73) = lcl_j19=>g15(  g34 = sy-index ).
  loop at g73 into data(er81).
  " comment out the write statements on cloud ABAP
 " write: / er81.
  endloop.
  " comment out the write statements on cloud ANAP
  "write: /.

  enddo.

  ENDMETHOD.

ENDCLASS.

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
  do j19=>u8( ) times.
  out->write( j19=>g15( g34 = sy-index ) ).
  enddo.
  ENDMETHOD.
  METHOD main.
  do j19=>u8(  ) times.
   data(g73) = j19=>g15(  g34 = sy-index ).
  loop at g73 into data(er81).
  " comment out the write statements on cloud ABAP
 " write: / er81.
  endloop.
  " comment out the write statements on cloud ANAP
  "write: /.

  enddo.

  ENDMETHOD.

ENDCLASS.

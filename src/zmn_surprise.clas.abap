CLASS zmn_surprise DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zmn_surprise IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA x TYPE ref to lcl_j19.
  x = new lcl_j19(  ).
  do 12 times.
  out->write( x->g15( g34 = sy-index ) ).
  enddo.
  ENDMETHOD.
ENDCLASS.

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
  DATA x91 TYPE ref to lcl_j19.
  x91 = new lcl_j19(  ).
  do 12 times.
  out->write( x91->g15( g34 = sy-index ) ).
  enddo.
  ENDMETHOD.
  METHOD main.
  DATA k63 TYPE ref to lcl_j19.
  k63 = new lcl_j19(  ).
  do 12 times.
   data(g73) = k63->g15(  g34 = sy-index ).
  loop at g73 into data(er81).
  " comment out the write statements on cloud ABAP
 " write: / er81.
  endloop.
  " comment out the write statements on cloud ANAP
  "write: /.

  enddo.

  ENDMETHOD.

ENDCLASS.

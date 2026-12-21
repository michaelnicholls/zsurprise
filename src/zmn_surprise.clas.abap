CLASS zmn_surprise DEFINITION   PUBLIC   FINAL   CREATE PUBLIC .

  PUBLIC SECTION.  methods main. INTERFACES if_oo_adt_classrun .

ENDCLASS.



CLASS zmn_surprise IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  do j19=>u8( ) times.   out->write( j19=>g15( sy-index ) ).   enddo.
  ENDMETHOD.
  METHOD main.
   " uncomment when on-premise
   " do j19=>u8(  ) times.    data(g73) = j19=>g15(  sy-index ).  loop at g73 into data(er81).  write: / er81. endloop. write: /. enddo.

  ENDMETHOD.

ENDCLASS.

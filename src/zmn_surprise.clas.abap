CLASS zmn_surprise DEFINITION   PUBLIC   FINAL   CREATE PUBLIC .

  PUBLIC SECTION.  methods main. INTERFACES if_oo_adt_classrun . CLASS-METHODS class_constructor.
PRIVATE SECTION.
  class-METHODS g15 IMPORTING g34 type i   RETURNING VALUE(p99) TYPE string_table.

  CLASS-METHODS u8 RETURNING VALUE(k32) type i.
  class-methods j78 importing o99 type i   RETURNING VALUE(v66) type string_table.
  class-methods u4 importing o8 type i c9 TYPE c RETURNING VALUE(q78) type string.
  CLASS-METHODS q6 importing p0 TYPE i RETURNING VALUE(x9) TYPE string.
  CLASS-methods z7  RETURNING VALUE(a8) TYPE string_table.
  CLASS-DATA e34 TYPE string_table.
ENDCLASS.

CLASS zmn_surprise IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
  do u8( ) times.   out->write( g15( sy-index ) ).   enddo.
  ENDMETHOD.
  METHOD main.
   " uncomment next line when on-premise
   " do u8(  ) times.    data(g73) = g15(  sy-index ).  loop at g73 into data(er81).  write: / er81. endloop. write: /. enddo.

  ENDMETHOD.
 method g15.
 if g34 = 1. p99 = z7(  ). endif.
   data(d6) = j78( g34 ).    data(v4) = j78( 0 ).   data(h66) = replace( val = v4[ 1 ]   sub = q6( 1 )   with = d6[ 1 ]   ).
   p99 = value #( base p99 ( h66  ) ( v4[ 2 ] )  (  u4( o8 = g34 c9 = '' )  )  ).
 data(p74) = g34 - 1.  do p74  times.
  p99 = value #( base p99 ( u4( o8 = ( p74 + 1 - sy-index  ) c9 = 'X' ) ) ).  enddo.  p99 = value #( base p99 (  ) ).
  endmethod.
    METHOD j78.
   split cl_web_http_utility=>decode_base64( encoded = CONV string(  e34[ o99 + 1 ] ) ) at ',' into table v66.
  ENDMETHOD.
  method u4.
  data(y7) = j78(  o8 ).    data(f9) = y7[ 2 ].
   if c9 is initial or o8 <> 1.    data(m7) = to_upper( f9+0(1) ) && f9+1 .
   else.    m7 = |{ q6( 2 ) } { f9 }|.    endif.     q78 = |{ m7 }|.
  endmethod.
  method class_constructor.
    e34 = value #(
 ( `T24gdGhlIG50aCBkYXkgb2YgQ2hyaXN0bWFzLE15IHRydWUgbG92ZSBnYXZlIHRvIG1l` )
( `Zmlyc3QsYSBwYXJ0cmlkZ2UgaW4gYSBwZWFyIHRyZWU=` )
( `c2Vjb25kLFR3byB0dXJ0bGUgZG92ZXM=` )
( `dGhpcmQsVGhyZWUgRnJlbmNoIGhlbnM=` )
( `Zm91cnRoLEZvdXIgY2FsbGluZyBiaXJkcw==` )
( `ZmlmdGgsRml2ZSBnb2xkZW4gcmluZ3M=` )
( `c2l4dGgsU2l4IGdlZXNlIGEtbGF5aW5n` )
( `c2V2ZW50aCxTZXZlbiBzd2FucyBhLXN3aW1taW5n` )
( `ZWlnaHRoLEVpZ2h0IG1haWRzIGEtbWlsa2luZw==` )
( `bmludGgsTmluZSBsYWRpZXMgZGFuY2luZw==` )
( `dGVudGgsVGVuIGxvcmRzIGEtbGVhcGluZw==` )
( `ZWxldmVudGgsRWxldmVuIHBpcGVycyBwaXBpbmc=` )
( `dHdlbGZ0aCxUd2VsdmUgZHJ1bW1lcnMgZHJ1bW1pbmc=` )
(  `bnRoLEFuZCxUaGUgMTIgZGF5cyBvZiBDaHJpc3RtYXM=` )
).

  endmethod.
  method u8.     k32 = lines( e34 ) - 2.   endmethod.
  METHOD q6.   data(j8) = j78( lines( e34 ) - 1 ).   x9 = j8[ p0 ].   ENDMETHOD.

  METHOD z7.
    a8 = value #( ( q6( 3 ) )  ( repeat( val = `=` occ = strlen( q6( 3 ) ) ) ) ).
  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class j19 definition .

  public section.
  class-METHODS g15 IMPORTING g34 type i
  RETURNING VALUE(p99) TYPE string_table.
  CLASS-METHODS class_constructor.
  CLASS-METHODS u8 RETURNING VALUE(k32) type i.
  protected section.
  class-methods j78 importing o99 type i
  RETURNING VALUE(v66) type string.
  class-methods u4 importing o8 type i c9 TYPE c RETURNING VALUE(q78) type string.
  CLASS-DATA e34 TYPE string_table.
  private section.
  endclass.

class j19 implementation.

  method g15.


   data(d6) = j78( o99 = g34 ).
  data(h66) = replace( val = cl_web_http_utility=>decode_base64(  encoded = conv string(  e34[ 1 ] ) ) sub = 'nth'
  with = substring_before( val = d6 sub = ',' ) ).
 p99 = value #( base p99 ( substring_before( val = h66 sub = ',' ) ) ( substring_after( val = h66 sub = ','  ) )
 (  u4( o8 = g34 c9 = '' )  )  ).
 data(p74) = g34 - 1.
 do p74  times.

  p99 = value #( base p99 ( u4( o8 = ( p74 + 1 - sy-index  ) c9 = 'X' ) ) ).
 enddo.
 p99 = value #( base p99 (  ) ).
  endmethod.

  METHOD j78.
   v66 = cl_web_http_utility=>decode_base64( encoded = CONV string(  e34[ o99 + 1 ] ) ).
  ENDMETHOD.

  method u4.
  data(y7) = j78(  o99 = o8 ).
   data(f9) = substring_after( val = y7  sub = ',' ).
   if c9 is initial or o8 <> 1.
   data(m7) = to_upper( f9+0(1) ) && f9+1 .
   else.
   m7 = |And { f9 }|.
   endif.
    q78 = |{ m7 }|.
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
( `dHdlbHRoLFR3ZWx2ZSBkcnVtbWVycyBkcnVtbWluZw==` )
).

  endmethod.

  method u8.
    k32 = lines( e34 ) - 1.
  endmethod.

endclass.

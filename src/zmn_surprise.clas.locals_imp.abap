*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_j19 definition .

  public section.
  METHODS g15 IMPORTING g34 type i
  RETURNING VALUE(p99) TYPE string_table.
  protected section.
  methods j78 importing o99 type i
  RETURNING VALUE(v66) type string.
  methods u4 importing o8 type i c9 TYPE c RETURNING VALUE(q78) type string.
  private section.
  endclass.

class lcl_j19 implementation.

  method g15.


   ASSIGN text-000 to FIELD-SYMBOL(<jm88>).
   data(d6) = j78( o99 = g34 ).
  data(h66) = replace( val = cl_web_http_utility=>decode_base64(  encoded = conv string(  <jm88> ) ) sub = 'nth'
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
    CASE o99.
      WHEN 1. ASSIGN TEXT-001 TO FIELD-SYMBOL(<b5>).
      WHEN 2. ASSIGN TEXT-002 TO <b5>.
      WHEN 3. ASSIGN TEXT-003 TO <b5>.
      WHEN 4. ASSIGN TEXT-004 TO <b5>.
      WHEN 5. ASSIGN TEXT-005 TO <b5>.
      WHEN 6. ASSIGN TEXT-006 TO <b5>.
      WHEN 7. ASSIGN TEXT-007 TO <b5>.
      WHEN 8. ASSIGN TEXT-008 TO <b5>.
      WHEN 9. ASSIGN TEXT-009 TO <b5>.
      WHEN 10. ASSIGN TEXT-010 TO <b5>.
      WHEN 11. ASSIGN TEXT-011 TO <b5>.
      WHEN 12. ASSIGN TEXT-012 TO <b5>.
    ENDCASE.
    v66 = cl_web_http_utility=>decode_base64( encoded = CONV string(  <b5> ) ).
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

endclass.

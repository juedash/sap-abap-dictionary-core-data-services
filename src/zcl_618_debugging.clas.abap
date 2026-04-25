CLASS zcl_618_debugging DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_618_debugging IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

*    DELETE FROM z618employ.
*    DELETE FROM z618depment.
*    COMMIT WORK.
*
*    SELECT employee_id, department_id
*      FROM z618employ
*      INTO TABLE @DATA(lt_emp).
*
*    SELECT id, head_id, assistant_id
*      FROM z618depment
*      INTO TABLE @DATA(lt_dep).
*
*    out->write( lt_emp ).
*    out->write( lt_dep ).




* Data selection
**********************************************************************

    SELECT FROM /dmo/i_connection_R
    FIELDS  Airlineid,
    connectionid,

*                 _Airline.Name,
                \_Airline-Name,
*                 _Airline-Name,
*                 _Airline~Name,
*                \_Airline~Name,
*
*                \_Airline-_Currency-CurrencyISOCode,
*                \_Airline-\_Currency-CurrencyISOCode,
                \_Airline\_Currency-CurrencyISOCode,
*                \_Airline~\_Currency~CurrencyISOCode,
*                \_Airline\_Currency~CurrencyISOCode,
*
                \_Airline\_Currency\_Text[                     Language = 'E' ]-CurrencyShortName AS CurrencyNameEN,
                \_Airline\_Currency\_Text[   MANY TO ONE WHERE Language = 'D' ]-CurrencyShortName AS CurrencyNameDE,
                \_Airline\_Currency\_Text[                     Language = 'E' ]-CurrencyShortName AS CurrencyName,
*                \_Airline-\_Currency-\_Text[ MANY TO ONE WHERE Language = 'D' ]-CurrencyShortName AS CurrencyNameDE,
*                \_Airline~\_Currency~\_Text[ 1:                Language = 'E' ]-CurrencyShortName AS CurrencyNameEN,
    DepartureAirport,
    DestinationAirport

    INTO TABLE @DATA(result).

* Output

    out->write(  data = result
                 name = 'Selection result' ).



  ENDMETHOD.

ENDCLASS.

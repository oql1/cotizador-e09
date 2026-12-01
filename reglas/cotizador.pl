:- consult(variante).

rechazo(embarque(_, Peso, _, _, _, _, _), peso_invalido) :- Peso =< 0.
rechazo(embarque(_, _, Distancia, _, _, _, _), distancia_invalida) :- Distancia =< 0.
rechazo(embarque(_, _, _, Tipo, _, _, _), tipo_desconocido) :- \+ recargo(Tipo, _, _).
rechazo(embarque(_, _, _, _, Puente, _, _), puente_desconocido) :- \+ cuota_puente(Puente, _).
rechazo(embarque(_, _, _, peligrosa, _, none, _), falta_numero_un).
rechazo(embarque(_, _, _, sobredimensionada, _, _, none), falta_permiso).
rechazo(embarque(_, Peso, _, Tipo, _, _, _), excede_peso_maximo) :-
    Tipo \== sobredimensionada, peso_maximo(Maximo), Peso > Maximo.

cotizar(E, error(Id, Motivo)) :-
    E = embarque(Id, _, _, _, _, _, _), once(rechazo(E, Motivo)), !.
cotizar(E, ok(Id, Cotizacion)) :-
    E = embarque(Id, _, _, _, _, _, _), calcular(E, Cotizacion).

pct(Monto, Porcentaje, Resultado) :- Resultado is (Monto * Porcentaje + 50) // 100.
aplica_descuento(Peso) :- descuento(Umbral, _, a_partir_de), Peso >= Umbral.
aplica_descuento(Peso) :- descuento(Umbral, _, mas_de), Peso > Umbral.
monto_descuento(Peso, Bruto, Descuento) :-
    aplica_descuento(Peso), !, descuento(_, Porcentaje, _), pct(Bruto, Porcentaje, Descuento).
monto_descuento(_, _, 0).
base(flete, Flete, _, Flete).
base(subtotal, Flete, Cuota, Base) :- Base is Flete + Cuota.

calcular(embarque(_, Peso, Distancia, Tipo, Puente, _, _),
         cotizacion(Bruto, Descuento, Flete, Cuota, Recargo, Ajuste, Total)) :-
    tarifa_km(Tarifa), Bruto is Distancia * Tarifa,
    monto_descuento(Peso, Bruto, Descuento), Flete is Bruto - Descuento,
    cuota_puente(Puente, Cuota), base_recargo(Criterio), base(Criterio, Flete, Cuota, Base),
    recargo(Tipo, Porcentaje, Fija), pct(Base, Porcentaje, Porcion), Recargo is Porcion + Fija,
    Subtotal is Flete + Cuota + Recargo, minimo(Minimo),
    Total is max(Subtotal, Minimo), Ajuste is Total - Subtotal.

resumen(Embarques, Resumen) :-
    findall(Puente-0, cuota_puente(Puente, _), PuentesIniciales),
    resumir(Embarques, PuentesIniciales, Resumen).

% El caso base es un lote vacio; cada paso agrega un resultado al resumen.
resumir([], PuentesIniciales, resumen(0, [], 0, PuentesIniciales)).
resumir([Embarque|Resto], PuentesIniciales, Resumen) :-
    cotizar(Embarque, Resultado),
    resumir(Resto, PuentesIniciales, Parcial),
    acumular(Resultado, Embarque, Parcial, Resumen).

acumular(error(Id, Motivo), _, resumen(Cantidad, Rechazados, Total, Puentes),
         resumen(Cantidad, [Id-Motivo|Rechazados], Total, Puentes)).
acumular(ok(_, cotizacion(_, _, _, _, _, _, Importe)),
         embarque(_, _, _, _, Puente, _, _),
         resumen(Cantidad0, Rechazados, Total0, Puentes0),
         resumen(Cantidad, Rechazados, Total, Puentes)) :-
    Cantidad is Cantidad0 + 1,
    Total is Total0 + Importe,
    sumar_puente(Puente, Importe, Puentes0, Puentes).

sumar_puente(Puente, Importe, [Puente-Total0|Resto], [Puente-Total|Resto]) :-
    !,
    Total is Total0 + Importe.
sumar_puente(Puente, Importe, [Otro-Total|Resto0], [Otro-Total|Resto]) :-
    sumar_puente(Puente, Importe, Resto0, Resto).

no-links =
    .text = SIN ENLACES
    .tts = No hay enlaces
    .morse = SIN ENLACES

incoming-text =
    .text = { $source } dice: { $body }
    .tts = { $kind ->
        [node] El nodo { $source } dice: { $body }
       *[callsign] { $source } dice: { $body }
        }
    .morse = { $source } DICE { $body }

peer-connected-local =
    .text = { $peer } se conectó
    .tts = { $peer } se conectó
    .morse = { $peer } CONECTADO

peer-disconnected-local =
    .text = { $peer } se desconectó
    .tts = { $peer } se desconectó
    .morse = { $peer } DESCONECTADO

link-status =
    .text = { $count ->
        [1] ENLACE { $peer } { $mode ->
            [transceive] TRANSMISIÓN Y RECEPCIÓN
            [monitor] ESCUCHA
           *[local] LOCAL
        }
       *[other] { $count } ENLACES { $peer } { $mode ->
            [transceive] TRANSMISIÓN Y RECEPCIÓN
            [monitor] ESCUCHA
           *[local] LOCAL
        }
    }
    .tts = { $count ->
        [1] Enlace { $peer } { $mode ->
            [transceive] transmisión y recepción
            [monitor] escucha
           *[local] local
        }
       *[other] { $count } enlaces { $peer } { $mode ->
            [transceive] transmisión y recepción
            [monitor] escucha
           *[local] local
        }
    }
    .morse = { $count ->
        [1] ENLACE { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCUCHA
           *[local] LOCAL
        }
       *[other] { $count } ENLACES { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCUCHA
           *[local] LOCAL
        }
    }

last-keyed-none =
    .text = SIN ÚLTIMA TRANSMISIÓN
    .tts = Ninguna estación ha transmitido
    .morse = SIN ULTIMA TX

last-keyed =
    .text = ÚLTIMA TRANSMISIÓN: { $peer }
    .tts = Último nodo en transmitir: { $peer }
    .morse = ULTIMA TX { $peer }

peer-connected-third-party =
    .text = { $first } SE CONECTÓ A { $second }
    .tts = { $first } se conectó a { $second }
    .morse = { $first } CONECTADO A { $second }

peer-disconnected-third-party =
    .text = { $first } SE DESCONECTÓ DE { $second }
    .tts = { $first } se desconectó de { $second }
    .morse = { $first } DESCONECTADO DE { $second }

day-of-week =
    .text = { $day ->
        [sunday] domingo
        [monday] lunes
        [tuesday] martes
        [wednesday] miércoles
        [thursday] jueves
        [friday] viernes
        *[saturday] sábado
    }
    .tts = { $day ->
        [sunday] domingo
        [monday] lunes
        [tuesday] martes
        [wednesday] miércoles
        [thursday] jueves
        [friday] viernes
        *[saturday] sábado
    }
    .morse = { $day ->
        [sunday] DOMINGO
        [monday] LUNES
        [tuesday] MARTES
        [wednesday] MIERCOLES
        [thursday] JUEVES
        [friday] VIERNES
        *[saturday] SABADO
    }

greeting-morning =
    .text = Buenos días
    .tts = Buenos días
    .morse = BUENOS DIAS

greeting-afternoon =
    .text = Buenas tardes
    .tts = Buenas tardes
    .morse = BUENAS TARDES

greeting-evening =
    .text = Buenas noches
    .tts = Buenas noches
    .morse = BUENAS NOCHES

time-announcement =
    .text = { $greeting_text }. Hora: { $time }.
    .tts = { $greeting_tts }. Hora: { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] en punto
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }y{ $join }{ $second }{ $join }{ $second_number ->
                [1] segundo
               *[other] segundos
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] de la mañana
       *[pm] de la tarde
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour }{ $join }{ $exact_hour ->
        [yes] en{ $join }punto
       *[no] { $minute }{ $include_seconds ->
            [yes] { $join }y{ $join }{ $second }{ $join }{ $second_number ->
                [1] segundo
               *[other] segundos
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = cero{ $join }{ $number ->
        [0] cero
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] cero
        [1] uno
        [2] dos
        [3] tres
        [4] cuatro
        [5] cinco
        [6] seis
        [7] siete
        [8] ocho
        [9] nueve
        [10] diez
        [11] once
        [12] doce
        [13] trece
        [14] catorce
        [15] quince
        [16] dieciséis
        [17] diecisiete
        [18] dieciocho
        [19] diecinueve
        [20] veinte
        [21] veintiuno
        [22] veintidós
        [23] veintitrés
        [24] veinticuatro
        [25] veinticinco
        [26] veintiséis
        [27] veintisiete
        [28] veintiocho
        [29] veintinueve
        [30] treinta
        [31] treinta y uno
        [32] treinta y dos
        [33] treinta y tres
        [34] treinta y cuatro
        [35] treinta y cinco
        [36] treinta y seis
        [37] treinta y siete
        [38] treinta y ocho
        [39] treinta y nueve
        [40] cuarenta
        [41] cuarenta y uno
        [42] cuarenta y dos
        [43] cuarenta y tres
        [44] cuarenta y cuatro
        [45] cuarenta y cinco
        [46] cuarenta y seis
        [47] cuarenta y siete
        [48] cuarenta y ocho
        [49] cuarenta y nueve
        [50] cincuenta
        [51] cincuenta y uno
        [52] cincuenta y dos
        [53] cincuenta y tres
        [54] cincuenta y cuatro
        [55] cincuenta y cinco
        [56] cincuenta y seis
        [57] cincuenta y siete
        [58] cincuenta y ocho
        [59] cincuenta y nueve
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = nodo,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Hora: { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatura: { $temperature }
    .tts = La temperatura es de { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label }: no disponible
    .tts = { $label } no está disponible.
    .morse = { $label } NO DISP

site-query-unavailable =
    .text = Lectura solicitada no disponible
    .tts = La lectura solicitada del emplazamiento no está disponible.
    .morse = LECTURA NO DISP

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label }: activo
    .tts = { $label }: activo.
    .morse = { $label } ACTIVO

site-input-inactive =
    .text = { $label }: inactivo
    .tts = { $label }: inactivo.
    .morse = { $label } INACTIVO

site-unit-volts =
    .text = voltios
    .tts = voltios
    .morse = V

site-unit-amps =
    .text = amperios
    .tts = amperios
    .morse = A

site-unit-celsius =
    .text = grados Celsius
    .tts = grados Celsius
    .morse = C

site-unit-watts =
    .text = vatios
    .tts = vatios
    .morse = W

site-unit-joules =
    .text = julios
    .tts = julios
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = revoluciones por minuto
    .morse = RPM

site-unit-percent =
    .text = por ciento
    .tts = por ciento
    .morse = POR CIENTO

loop-rejected =
    .text = ENLACE AL NODO { $node } RECHAZADO: CREARÍA UN BUCLE
    .tts = Se rechazó la conexión a { $node } porque crearía un bucle de enlaces
    .morse = ENLACE A { $node } RECHAZADO POR BUCLE

remote-command-unsupported =
    .text = EL NODO { $node } NO ADMITE ÓRDENES REMOTAS
    .tts = No se admiten órdenes remotas para { $node }
    .morse = NODO { $node } SIN ORDENES REMOTAS

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nodo { $node } { $callsign }
       *[node] nodo { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nodo { $node } { $callsign }
       *[node] nodo { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODO { $node } { $callsign }
       *[node] NODO { $node }
    }

priority-group-selected =
    .text = { $group }: NODO { $peer } CONECTADO
    .tts = { $group }. { $peer } se conectó
    .morse = { $group } NODO { $peer } CONECTADO

priority-group-unavailable =
    .text = { $group } NO DISPONIBLE
    .tts = { $group } no está disponible
    .morse = { $group } NO DISP

scheduled-link-change =
    .text = { $direction ->
        [connect] Conexión a { $target } en { $time_remaining }
       *[disconnect] Desconexión de { $target } en { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] CONEXION A { $target } EN { $time_remaining }
       *[disconnect] DESCONEXION DE { $target } EN { $time_remaining }
        }

repeater-timed-out =
    .text = El repetidor agotó el tiempo de transmisión tras { $duration }.
    .tts = El repetidor agotó el tiempo de transmisión tras { $duration }.
    .morse = LIMITE TX TRAS { $duration }

repeater-timeout-cleared =
    .text = Se restableció el temporizador del repetidor.
    .tts = Se restableció el temporizador del repetidor.
    .morse = LIMITE TX RESTABLECIDO

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mes
           *[other] { $count } meses
            }
        [week] { $count ->
            [one] { $count } semana
           *[other] { $count } semanas
            }
        [day] { $count ->
            [one] { $count } día
           *[other] { $count } días
            }
        [hour] { $count ->
            [one] { $count } hora
           *[other] { $count } horas
            }
        [minute] { $count ->
            [one] { $count } minuto
           *[other] { $count } minutos
            }
       *[second] { $count ->
            [one] { $count } segundo
           *[other] { $count } segundos
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } y { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Nivel de pico: { $peak_dbfs } dBFS. Nivel eficaz: { $rms_dbfs } dBFS.
    .tts = Nivel de pico: { $peak_dbfs } dBFS. Nivel eficaz: { $rms_dbfs } dBFS.
    .morse = PICO { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = ningún dígito
    .tts = ningún dígito
    .morse = SIN DIGITOS
pad-test-overflow =
    .text = demasiados dígitos
    .tts = demasiados dígitos
    .morse = DEMASIADOS DIGITOS
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] asterisco
        [pound] almohadilla
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ASTERISCO
        [pound] ALMOHADILLA
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Orden para la radio remota completada.
    .morse = REMOTO OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] La radio remota está ocupada. Intente de nuevo.
        [stopped] La radio remota no está disponible.
        [stale_source] Orden para la radio remota cancelada.
       *[rejected] Falló la orden para la radio remota. Error { $code }.
        }
    .morse = REMOTE { $reason ->
        [busy] OCUPADO
        [stopped] NO DISP
        [stale_source] CANCELADO
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hercios
        [2] milivatios
        [3] D C S
        [4] decibelios
        [5] palabras por minuto
        [6] relación
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] PPM
        [6] RELACION
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Frecuencia de recepción
        [2] Frecuencia de transmisión
        [3] Modo
        [4] Ancho de banda de paso
        [5] V F O de recepción
        [6] V F O de transmisión
        [7] Frecuencias separadas
        [8] Desplazamiento del repetidor
        [9] Ajuste incremental de recepción
        [10] Ajuste incremental de transmisión
        [11] Potencia de transmisión
        [12] C T C S S de transmisión
        [13] C T C S S de recepción
        [14] D C S de transmisión
        [15] D C S de recepción
        [16] Codificación C T C S S
        [17] Decodificación C T C S S
        [20] Pulsar para hablar
        [21] Detección de portadora
        [100] Ganancia de audio
        [101] Ganancia de radiofrecuencia
        [102] Ganancia de micrófono
        [103] Silenciador
        [104] Compresión
        [105] Control automático de ganancia
        [106] Desplazamiento de frecuencia intermedia
        [107] Preamplificador
        [108] Atenuador
        [109] Reducción de ruido
        [110] Filtro de rechazo
        [111] Velocidad del manipulador
        [200] Antena
        [300] Supresor de impulsos
        [301] Reducción de ruido activada
        [302] Filtro de rechazo automático
        [303] Filtro de rechazo manual
        [304] Compresor activado
        [305] Acoplador de antena activado
        [306] Monitor
        [307] Ajuste incremental de recepción activado
        [308] Ajuste incremental de transmisión activado
        [400] Fuente de codificación
        [401] Fuente de señal de decodificación
        [402] Fuente de programación de decodificación
        [403] D C S de transmisión invertido
        [404] D C S de recepción invertido
       *[other] Ajuste { $selector }
        }
    .morse = AJ { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Ajustes solicitados.
        [applied] Ajustes aplicados.
        [observed] Ajustes observados.
       *[memory] Ajustes de memoria.
        } { $available ->
        [0] No disponible.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] SOL
        [applied] APL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N D
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Recepción en hercios
        [tx_hz] Transmisión en hercios
        [mode] Modo
        [bandwidth_hz] Banda de paso en hercios
        [rx_vfo] V F O de recepción
        [tx_vfo] V F O de transmisión
        [split] Frecuencias separadas activadas
        [offset_hz] Desplazamiento en hercios
        [rit_hz] Ajuste incremental de recepción en hercios
        [rit_enabled] Ajuste incremental de recepción activado
        [xit_hz] Ajuste incremental de transmisión en hercios
        [xit_enabled] Ajuste incremental de transmisión activado
        [power_mw] Potencia en milivatios
        [channel] Canal
        [encode_source] Fuente del codificador
        [encode_control_source] Fuente de control del codificador
        [encode_enabled] Codificador activado
        [encode_ctcss_tenths_hz] C T C S S de codificación en hercios
        [encode_dcs_bits] Código D C S de codificación
        [encode_inverted] Codificación invertida
        [decode_source] Fuente del decodificador
        [decode_control_source] Fuente de control del decodificador
        [decode_enabled] Decodificador activado
        [decode_ctcss_tenths_hz] C T C S S de decodificación en hercios
        [decode_dcs_bits] Código D C S de decodificación
        [decode_inverted] Decodificación invertida
        [tx_inhibited] Transmisión inhibida
        [receive_permitted] Recepción permitida
        [serviced_ptt] PTT atendido
        [running] Exploración en curso
        [paused] Exploración en pausa
        [list] Lista de exploración
        [activity_hold] Retención por actividad
        [direction] Dirección de exploración
        [priority] Memoria prioritaria
        [failed_memory] Memoria con fallo
        [last_error] Último error de exploración
        [deadline_ms] Próxima acción en milisegundos
        [skipped] Elementos omitidos
        [dwell_ms] Tiempo de permanencia en milisegundos
        [resume_delay_ms] Demora de reanudación en milisegundos
       *[memory] Memoria actual
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODO
        [bandwidth_hz] ANCHO HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SEP
        [offset_hz] DESP HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] POT MW
        [channel] CAN
        [encode_source] COD FUENTE
        [encode_control_source] COD CTRL
        [encode_enabled] COD
        [encode_ctcss_tenths_hz] COD HZ
        [encode_dcs_bits] COD DCS
        [encode_inverted] COD INV
        [decode_source] DEC FUENTE
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT ACT
        [running] EXPL
        [paused] PAUSA
        [list] LISTA
        [activity_hold] RET
        [direction] DIR
        [priority] PRI
        [failed_memory] FALLO MEM
        [last_error] ERR EXPL
        [deadline_ms] SIG MS
        [skipped] OMIT
        [dwell_ms] PERM MS
        [resume_delay_ms] REAN MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Banda lateral superior
            [4] Banda lateral inferior
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P del controlador
            [2] Externa
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P del controlador
            [2] Externa
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] no disponible
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N D
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memoria
       *[scans] Lista de exploración
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] EXPL
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, selector { $selector }. Lee { $read }, escribe { $write }. { $minimum } a { $maximum } { remote-unit.tts }, { $places } decimales.
    .morse = AJ { $selector } L { $read } E { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DEC { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Selector { $selector }, opción { $value }.
    .morse = AJ { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = No quedan { $catalog ->
        [capabilities] ajustes
        [memories] memorias
       *[scans] listas de exploración
        }.
    .morse = END { $catalog ->
        [capabilities] AJ
        [memories] MEM
       *[scans] EXPL
        }

dtmf-macro-stopped =
    .text = Macro de órdenes detenida
    .tts = Macro de órdenes detenida
    .morse = MACRO DETENIDA

phone-authentication =
    .text = { $state ->
        [login] Marque el número de buzón y luego la almohadilla
        [password] Introduzca la contraseña y pulse la almohadilla
        [authenticated] Buzón autenticado
        [unavailable] La operación solicitada no está disponible
        [failed] La orden falló
       *[retry] No se pudo iniciar sesión. Marque el número de buzón y luego la almohadilla
        }
    .tts = { $state ->
        [login] Marque el número de su buzón y luego la almohadilla
        [password] Introduzca su código de acceso y pulse la almohadilla
        [authenticated] Buzón autenticado
        [unavailable] La operación solicitada no está disponible
        [failed] La orden falló
       *[retry] No se pudo iniciar sesión. Marque el número de buzón y luego la almohadilla
        }
    .morse = { $state ->
        [login] BUZON ALMOHADILLA
        [password] CLAVE ALMOHADILLA
        [authenticated] ACCESO OK
        [unavailable] OPERACION NO DISP
        [failed] FALLO ORDEN
       *[retry] FALLO ACCESO BUZON ALMOHADILLA
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] La operación solicitada no está disponible
        [muted] Silenciado
        [unmuted] Silencio desactivado
        [failed] La orden falló
       *[completed] Orden completada
        }
    .morse = { $result ->
        [unavailable] OPERACION NO DISP
        [muted] SILENCIADO
        [unmuted] SILENCIO DESACT
        [failed] FALLO ORDEN
       *[completed] ORDEN COMPLETA
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] La línea está ocupada.
        [unanswered] No contestaron la llamada.
        [declined] Se rechazó la llamada.
       *[failed] No se pudo completar la llamada.
        }
    .morse = FALLO LLAMADA

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Marque el número de su buzón y luego { $terminator }.
        [pin] Marque su código de acceso y luego { $terminator }. { voice-menu-back.tts }
        [retry] No se pudo iniciar sesión. Marque el número de su buzón y luego { $terminator }.
        [menu] { $voice ->
                [shown] Oír mensajes: 1. Dejar mensaje: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Teléfono a radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Avisos: 4.
               *[hidden] { "" }
            } Termine con { $terminator }.
        [folders] Pulse 1 para mensajes recibidos o 2 para guardados. { voice-menu-back.tts }
        [inbox] 1 escuchar, 2 saltar, 3 guardar, 4 borrar. { voice-menu-back.tts }
        [empty] No hay más mensajes. { voice-menu-back.tts }
        [destination] Marque el número del buzón de destino y luego { $terminator }. { voice-menu-back.tts }
        [record-rf] Pulse el PTT para grabar. Suéltelo para terminar. { voice-menu-back.tts }
        [record-phone] Grabe tras el tono. Termine con { $terminator }. { voice-menu-back.tts }
        [review] Grabación lista. 1 escuchar, 2 regrabar, 3 { $review_action ->
                [send] enviar
               *[save] guardar
            }. { voice-menu-back.tts }
        [saved] Guardado.
        [full] El almacenamiento de mensajes está lleno.
        [interval] Marque el intervalo en minutos y luego { $terminator }. { voice-menu-back.tts }
        [announcement] Para crear un aviso, pulse 0; para recorrer los avisos, pulse 1. { voice-menu-back.tts }
       *[unavailable] La operación solicitada no está disponible.
        }
    .morse = { $state ->
        [mailbox] Marque el numero de su buzon y luego { $terminator }.
        [pin] Marque su codigo de acceso y luego { $terminator }. { voice-menu-back.morse }
        [retry] No se pudo iniciar sesion. Marque el numero de su buzon y luego { $terminator }.
        [menu] { $voice ->
                [shown] Oir mensajes: 1. Dejar mensaje: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefono a radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Avisos: 4.
               *[hidden] { "" }
            } Termine con { $terminator }.
        [folders] Pulse 1 para mensajes recibidos o 2 para guardados. { voice-menu-back.morse }
        [inbox] 1 escuchar, 2 saltar, 3 guardar, 4 borrar. { voice-menu-back.morse }
        [empty] No hay mas mensajes. { voice-menu-back.morse }
        [destination] Marque el numero del buzon de destino y luego { $terminator }. { voice-menu-back.morse }
        [record-rf] Pulse el PTT para grabar. Sueltelo para terminar. { voice-menu-back.morse }
        [record-phone] Grabe tras el tono. Termine con { $terminator }. { voice-menu-back.morse }
        [review] Grabacion lista. 1 escuchar, 2 regrabar, 3 { $review_action ->
                [send] enviar
               *[save] guardar
            }. { voice-menu-back.morse }
        [saved] Guardado.
        [full] El almacenamiento de mensajes esta lleno.
        [interval] Marque el intervalo en minutos y luego { $terminator }. { voice-menu-back.morse }
        [announcement] Para crear un aviso, pulse 0; para recorrer los avisos, pulse 1. { voice-menu-back.morse }
       *[unavailable] La operacion solicitada no esta disponible.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Para volver, marque { $back } cero y luego { $terminator }.
    .morse = Para volver, marque { $back } cero y luego { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } tiene un mensaje nuevo.
       *[other] { $callsign } tiene { $count } mensajes nuevos.
        }
    .morse = { $count ->
        [one] { $callsign } tiene un mensaje nuevo.
       *[other] { $callsign } tiene { $count } mensajes nuevos.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 siguiente. 2 intervalo. 3 cambiar grabación. { voice-menu-back.tts }
    .morse = { $name }. 1 siguiente. 2 intervalo. 3 cambiar grabacion. { voice-menu-back.morse }

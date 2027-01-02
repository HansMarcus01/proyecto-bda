
# Contexto Organizacional

## Ventas Digitales

Registro de clientes, cotizaciones y su análisis

- Cliente
- Cotizacion
- Historico estatus cotizacion
- Estatus cotizacion
- Huella
- Genero
- Siniestro automovilistico
- seguro auto
- Seguro Medico
- Droga consumida

De 7:00 a 23:00 h, con picos de demanda en campañas comerciales; nuevas versiones cada quincena

## Pólizas y cobranza

Emisión y renovación de pólizas, facturación y cargos automáticos

- Poliza
- Tipo tarjeta
- Tarjeta credito
- Pago

Horario de oficina; los cargos automáticos se procesan cada noche. Sujeta a auditorías fiscales

## Atención de siniestros

Recepción y seguimiento de siniestros médicos y de auto

- Siniestro auto
- Siniestro medico
- Hospital
- Peritaje

24 horas, los 365 días: una interrupción afecta a asegurados en situación de emergencia

## Operación en campo

Administración de ajustadores y recepción de las ubicaciones que reportan sus vehículos

- Ajustador
- Localización

24 horas; la información de ubicaciones la envía un proveedor externo de rastreo


# Modulos de operaciones

Tabla modulos

## PRIMER MODULO

Va a estar destinada a la administación del area de ventas digital y de las polizas y cobranzas

### Entidades que pertenecen al modulo

- Cliente
- Cotizacion
- Historico estatus cotizacion
- Estatus cotizacion
- Huella
- Genero
- Siniestro automovilistico
- seguro auto
- Seguro Medico
- Droga consumida
- Poliza
- Tipo tarjeta
- Tarjeta credito
- Pago

## Segundo Modulo

Va a estar destinada a la administración del area de atencion de siniestros.

### Entidades que pertenecen al modulo

- Siniestro auto
- Siniestro medico
- Hospital
- Peritaje


- Poliza (proyeccción ()) (en caso de que no funcione esta idea)


## Tercer Modulo o Modulo de rastreo y telemetria

Va a estar destinado a la administración del area de Operación de campo.

### Entidades que pertenecen al modulo

- Ajustador
- Localización


FK              Tabla hija(módulo)              Tabla padre (módulo)    Frecuencia de actualización de la tabla padre
Poliza(id)   Siniestro_auto (modulo 2)           Poliza (modulo 1)   Cada vez que un cliente decida contratar una cotizacion







Estrategia          Justificación
Tabla de              Dado que la tabla padre se estima que tenga miles de registros al día, la estrategia de replicación no
proyección            seria conveniente debido a que se tendira que realizar una sincronización exhaustiva. Y ya que
                      realmente la solo nos interesa conocer para cada siniestro, que se tenga una poliza vigente, la mejor estrategia para este caso es realizar una proyección de la tabla padre en el modulo 2. En caso de que un cliente haya realizado la contratación, dar un lapso de tiempo para actualizar esta proyección. Esto en caso de que la sincronzación falle y tengamos que reintenarla o revivir a RECO




FK              Tabla hija(módulo)              Tabla padre (módulo)    Frecuencia de actualización de la tabla padre
Poliza(id)   Siniestro_auto (modulo 2)           Poliza (modulo 1)   Cada vez que un cliente decida contratar una cotizacion

Estrategia          Justificación
Tabla de              Dado que la tabla padre se estima que tenga miles de registros al día, la estrategia de replicación no
proyección            seria conveniente debido a que se tendira que realizar una sincronización exhaustiva. Y ya que
                      realmente la solo nos interesa conocer para cada siniestro, que se tenga una poliza vigente, la mejor estrategia para este caso es realizar una proyección de la tabla padre en el modulo 2. En caso de que un cliente haya realizado la contratación, dar un lapso de tiempo para actualizar esta proyección. Esto en caso de que la falle y tengamos que reintenarla o revivir a RECO


FK              Tabla hija(módulo)              Tabla padre (módulo)    Frecuencia de actualización de la tabla padre
Ajustado_id         Peritaje (modulo 2)             ajustador (modulo 3)  Cada vez que se contrate a un nuevo ajustador
                                                    No se contrata con frecuencia nuevos ajustadores (solo cuando alguno renunica o la cobertura actual no es suficiente.)


Estrategia          Justificación
Replicación         Ya que no es frecuente que se contrate nuevos ajustadores y la tabla por ende no cresca demásiado a lo
                    largo del tiempo las sincronizaciones entre los modulos no serian tan frecuentes, por lo que no seria una operación tan costosa. Cada vez que se realice alguna contratación se hara la sincronizacion.


Módulo      Descripción                 Área responsable            Usuario dueño                  PDB
            Este modulo se              (Ventas Digitales
                                        Pólizas y cobranza)
            encarga de el registo
            de clientes y del calculo
            de sus cotizaciones
Ven-Pags                                                              ven_pags_admin                ven_pags_pdb
            Una vez la cotización sea
            aprobada el area encargada
            de realizar el tramite
            de la poliza, se hara carga
            de registrar los pagos




Reg-Sin     Este modulo se encarga de la
            atención de reportes de sinie   Atención de siniestros    reg_sin_admin                   reg_sin_pdb
            stros y de sus respectivos
            seguimientos.


Telemetr    Este modulo se encarga de                                  telemetr_admin                   telemetr_pdb
            registrar las ubicaciones
            de nuestros ajustadores
            y así proporcionarlos           Operación en campo
            de la mejor forma posible
            a los siniestros
            automovilistivcos

Clientes

registros =  (40000)(12) x 5 = 2.4 millones + 2.5 millones
  Tamaño = 4.9 millones x 1 = 4.67 GB
  con margen 4.67 + (4.67)(0.2) = 5.604 GB

rnf-01

clientes.foto

objeto = (40000)(12) *  5 = 2.4 millones + 2.5 millones = 4.9 millones de fotos al finalizar el año
  tamaño = 4.9 millones * 250 = 1168 Gb = 1.168 Tb

rnf-01, rnf-02

cliente.huella

objetos = (40000)(10)(12) * 5 = 24 millones + 2.5 millones = 29.5 millones de huellas al finalizar el año
  tamaño = 29.5 * 30 = 844 GB
(REVISAR CALCULO)
objetos = (40000)(10)(12) * 5 = 24 millones + 2.5 millones(10) = 49 millones de huellas al finalizar el año
  tamaño = 49 * 30 KB = 1.401 TB



rnf-01, rnf-02


Cotizacion

registros = (((15000 * 305) + (45000 * 60)) * 5) + 18 millones = 36,375,000 + 18000000 = 54375000 = 54.375 millones
  tamaño = 54.375x10^6 * 1.2 = 62.22 GB
  con margen = 62.22 + 62.22(0.20) = 74.66 GB

rnf-03

Historico_estatus_cotizacion

registros =  (36,375,000 * 4) + 70 = 145.5 millones + 70 millones = 215.5 millones
tamaño = 215.5x10^6 * 0.06 = 12.33 GB

Historico.pk
Tamaño= 215.5 millones (0.006+0.012) * 1.2 = 4.44 GB

historico.fk
Tamaño= 215.5 millones (0.006+0.012) * 1.2 = 4.44 GB

rnf-03, rnf-04

cotización.pdf_rechazo

objetos =  (((15000 * 305) + (45000 * 60))) (0.35) * 2 + 3.8 = 5.0925 millones + 3.8 = 8.8925 millones
tamaño = 8.8925 millones+ 120 = 1017.66 GB = 1.01766 TB

rnf-03, rnf-05

poliza

registo = 1.2x10^6 * 5 + 1.8 = 7.8 millones de registros
tamaño = 7.8 millones * 1kb = 7.438 GB
con margen = 7.438 + 7.438(0.2) = 8.92 GB

poliza.factura
objetos = 1.2x10^6 * 5 + 1.8 = 7.8 millones de registros
tamaño = 7.8 millones * 20 kb = 148.77 GB

rnf-06

Pago

registro = 1.5 millones x 12 * 5 + 45 millones de cargos = 90 millones + 45 millones = 135 millones
tamaño = 135 * 0.5 = 64.37 GB
con margen=  64.37 +  64.37(0.20 ) = 77.24 GB

pago.pk


rnf-07

Pago.comprobante

objetos = 1.5 millones x 12 * 5 + 45 millones de cargos = 90 millones + 45 millones = 135 millones
tamaño =  135 * 60 = 7724.76 GB = 7.72476 TB

rnf-07

Siniestro_auto y siniestro_medico

registros = (900 * 304) + (900*2.5*61) * 10 + 3 millones  = 410850 * 10 + 3 millones = 4108500 = 7.1085 millones
tamaño = 7.1085 * 2kb = 13.55 GB
con margen = 13.55 + 13.55(0.2) = 16. GB26

rnf-08


Localizacion
registos = 1200 * (86400/30) * 90  = 311.04 millones + 311 millones = 622.04 millones
tamaño = 622.04 millones * 0.060 bytes = 35.593 GB

Localizacion.pk
tamaño = 622.04x10^6 * (0.006 + .012) * 1.2 = 12.813 GB


Localizacion.fk
tamaño = 1200 * (0.006 + .012) * 1.2 = 25.92 KB

## Archivos comunes de la CDB

OPCION A (c1-r1-01 y c1-r1-02, exclusivos)

Ya que nuestra base de datos requiere una alta disponibilidad para atender los siniestros de nuestros clientes, en caso de que un control file resulte dañado. Requeriria cerrar de forma temporal la base para poder arreglarla y por lo tanto interumpiria la operacion de la base.

## Paso 1: grupos de segmentos (PDB (ven_pags_pdb))


MODULO 1

GRUPOS 1 (LOS PRIMEROS TRES AÑOS SON PARA CALCULOS) (SSD) (particionamiento por año)
rnf-10
Contiene las tablas e indices de:
- Cliente
- tipo tarjeta
- Genero
- Estatus cotizacion
- marca
- modelo
- categoria
- Historico estatus cotizacion (ULTIMOS TRES AÑOS)
- Cotizacion (ULTIMOS TRES AÑOS)
- Siniestro automovilistico (ULTIMOS TRES AÑOS)
- seguro auto (ULTIMOS TRES AÑOS)

a excepción de cotizacion.pdf_rechazado

grupo 2 (MÁS DE TRES AÑOS PARA AUDITORIAS) (HDD) (READ ONLY)
 rnf-10

SE almacenan los registros e indices particionaods de estas tablas.
- Historico estatus cotizacion
- Cotizacion
- Siniestro automovilistico
- seguro auto

GRUPO 3 (Cifrado) (SSD)
rnf-15
rnf-16
UTilizado para el cifrado se almacena las tablas y los indices
- Tarjeta
- Droga consumida
- Seguro Medico

Grupo 4 almacena las huellas y las fotos junto con el indice de la tabla de huellas. (blobs que no son consultados mucho)
rnf-12
(HDD - SDD)
- Huella
- foto de cliente

GRUPO 5 (despues de tres años para auditorias) (READ ONLY)
(HDD)
- Seguro Medico

Grupo 6 BLOBS (CADA AÑO SE CREA UNO)
 rnf-13
 (HDD)
- cotización.pdf_rechazado
- pago.comprobante_pago
- facturas_digitales

rnf-14
rnf-11

GRUPO 7 (Area de pagos corbos) Tablas e indices menos el blob de poliza.facturas

- poliza (EL ULTIMO AÑO)
- pago  (EL ULTIMO AÑO)

Grupo 8 (PAGOS Y POLIZAS DESPUES DEL PRIMER AÑO) (READ ONLY)
(NUBE - HDD (DEPENDE))
- poliza (Despues del primer año)
- pago  (Despues del primer año)

MODULO 2

Grupo 9 (REGISTROS DEL ULTIMO AÑO) (almacenan tables e indices)
(SSD)
- Siniestro  auto (EL ULTIMO AÑO)
- Siniestro medico (EL ULTIMO AÑO)
- Catogo de hospitales
- Peritaje
- ajustadores
- Proyección de poliza (poliza_id, folio, fecha_inicio y fecha_fin)

Grupo 10 (Registros despues del año) (READ ONLY)
(HDD - NUBE)
- Siniestros auto (Despues del primer año)
- Siniestro medico (Despues del primer año)

MODULO 3


GRUPO 11 (LOS DATOS DE LAS ULTIMAS 24 HORAS) La tabla localización y los indices de localizacion (fk) (nologging)
(SSD)
- Localización


GRUPO 12 (POSTERIOR A LAS 24 HORAS) la tabla localizacion y el indice de la fk (READ ONLY) (nologging)
(NUBE)
- localización


## Paso 2: tablespaces y su ubicación

#: 01
contenedor: cdb$root
tablespace: system, sysaux, undotbs1, temp
grupo: — (tablespaces base)
punto de montaje: c1-r10-01
tamaño estimado: — (se define en la parte 3)
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 02
contenedor: pdb$seed
tablespace: system, sysaux, undotbs1, temp
grupo: — (tablespaces base)
punto de montaje: c1-r10-01
tamaño estimado: — (se define en la parte 3)
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 03
contenedor: ven_pags_pdb
tablespace: system, sysaux, undotbs1, temp
grupo: — (tablespaces base)
punto de montaje: c1-r10-02
tamaño estimado: — (se define en la parte 3)
tipo: S
cifrado: S
compresión: N
modo: RW
redo: L

#: 04
contenedor: ven_pags_pdb
tablespace: ven_pags_c1_data_tbs
grupo: g-01
punto de montaje: c1-r10-02
tamaño estimado: cliente 5.6 + cotizacion (últimos 3 años) 30.0 + historico_estatus_cotizacion (últimos 3 años) 6 + índices del histórico particionado para optimiazar calculos 3 = ≈ 47 GB. Catálogos, seguro_auto y siniestro_automovilistico incluidos en rnf-03 o pequeños
tipo: B
cifrado: N
compresión: N
modo: RW
redo: L

#: 05
contenedor: ven_pags_pdb
tablespace: ven_pags_c2_hist_<aaaa>_tbs
grupo: g-02
punto de montaje: c2-r10-01
tamaño estimado: cotizacion 15 + historico_estatus_cotizacion 6.6 + índices del histórico incluiria la historia de el resto 5 (≈ 28 GB por año). seguro_auto y siniestro_automovilistico incluidos en rnf-03
tipo: S
cifrado: N
compresión: S
modo: RO
redo: L (porque no no logging)

#: 06
contenedor: ven_pags_pdb
tablespace: ven_pags_c1_cif_tbs
grupo: g-03
punto de montaje: c1-r10-02
tamaño estimado: tarjeta_credito, seguro_medico y droga_consumida (últimos 3 años) sin estimación propia ≈ 20, incluidos en rnf-03 (tablas pequeñas frente al resto del grupo)
tipo: S
cifrado: S
compresión: N
modo: RW
redo: L

#: 07
contenedor: ven_pags_pdb
tablespace: ven_pags_c2_bio_tbs
grupo: g-04
punto de montaje: c2-r10-02
tamaño estimado: cliente.foto 1,168 + huella.huella_digital 1,402 (49 M × 30 KB)  ≈ 2,570 GB
tipo: B
cifrado: S
compresión: N
modo: RW
redo: L

#: 08
contenedor: ven_pags_pdb
tablespace: ven_pags_c2_cif_<aaaa>_tbs
grupo: g-05
punto de montaje: c2-r10-01
tamaño estimado: seguro_medico y droga_consumida de más de 3 años, sin estimación propia, incluidos en rnf-03
tipo: S
cifrado: S
compresión: S
modo: RO
redo: L

#: 09
contenedor: ven_pags_pdb
tablespace: ven_pags_c2_lob_<aaaa>_tbs
grupo: g-06
punto de montaje: c2-r10-03
tamaño estimado: pago.comprobante_pago ≈ 1.5 TB + cotizacion.pdf_rechazo ≈ 500 GB + poliza.factura_digital 50 GB = ≈ 2.05TB
tipo: B
cifrado: N
compresión: N
modo: RW
redo: L

#: 10
contenedor: ven_pags_pdb
tablespace: ven_pags_c1_cobr_tbs
grupo: g-07
punto de montaje: c1-r10-02
tamaño estimado: poliza 1.4 + pago 10.3 + índices de pago 0.4 = ≈ 12 GB (año en curso)
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 11
contenedor: ven_pags_pdb
tablespace: ven_pags_c2_cobr_<aaaa>_tbs
grupo: g-08
punto de montaje: c2-r10-02
tamaño estimado: poliza 7.5 + pago 66.9 + índices de pago 2.6 = ≈ 77 GB (≈ 19 GB por año)
tipo: S
cifrado: N
compresión: S
modo: RO
redo: L

#: 12
contenedor: reg_sin_pdb
tablespace: system, sysaux, undotbs1, temp
grupo: — (tablespaces base)
punto de montaje: c1-r10-03
tamaño estimado: — (se define en la parte 3)
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 13
contenedor: reg_sin_pdb
tablespace: reg_sin_c1_data_tbs
grupo: gr-01
punto de montaje: c1-r10-03
tamaño estimado: siniestro_auto y siniestro_medico del último año ≈ 1 GB; peritaje, ajustador, hospital y proyección de póliza pequeños
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 14
contenedor: reg_sin_pdb
tablespace: reg_sin_c2_hist_<aaaa>_tbs
grupo: gr-02
punto de montaje: c2-r1-01
tamaño estimado: siniestros de años anteriores ≈ 15 GB (total 16.3 GB con el último año)
tipo: S
cifrado: N
compresión: S
modo: RO
redo: L

#: 15
contenedor: telemtr_pdb
tablespace: system, sysaux, undotbs1, temp
grupo: — (tablespaces base)
punto de montaje: c1-r10-04
tamaño estimado: — (se define en la parte 3)
tipo: S
cifrado: N
compresión: N
modo: RW
redo: L

#: 16
contenedor: telemtr_pdb
tablespace: telemtr_c1_data_tbs
grupo: gp-01
punto de montaje: c1-r10-04
tamaño estimado: 3.46 M filas por día (1,200 × 2,880): tabla 0.24 + índice PK 0.10 + índice compuesto (ajustador_rid, fecha) 0.10 = ≈ 0.45 GB
tipo: S
cifrado: N
compresión: N
modo: RW
redo: NL

#: 17
contenedor: telemtr_pdb
tablespace: telemtr_c2_hist_tbs
grupo: gp-02
punto de montaje: c2-r1-02
tamaño estimado: con 622.04 M de registros: tabla 41.7 + índice PK 16.7 + índice compuesto (ajustador_rid, fecha) 17.4 = ≈ 76 GB
tipo: B
cifrado: N
compresión: N
modo: RW
redo: NL

## Indexado

#: 01
PDB: ven_pags_pdb
Tabla: cliente
Columnas: tarjeta_credito_id
Tipo: N
Unicidad: U
Tablespace: ven_pags_c1_data_tbs
Motivo: FK (relación 1:1, cada cliente registra una sola tarjeta)

#: 02
PDB: ven_pags_pdb
Tabla: cliente
Columnas: email
Tipo: N
Unicidad: U
Tablespace: ven_pags_c1_data_tbs
Motivo: Que un cliente no se registre con un email ya registrado

#: 03
PDB: ven_pags_pdb
Tabla: cliente
Columnas: clave_fiscal
Tipo: N
Unicidad: U
Tablespace: ven_pags_c1_data_tbs
Motivo: Encontrar de forma eficente a un cliente por su clave fiscal

#: 04
PDB: ven_pags_pdb
Tabla: huella
Columnas: cliente_id, num_huella
Tipo: N (compuesto)
Unicidad: U
Tablespace: ven_pags_c1_data_tbs
Motivo: pK compuesta (cliente_id,num_huella); evita repetir el número de huella de un cliente. S especifica ya que es una pk compuesta

#: 05
PDB: ven_pags_pdb
Tabla: cotizacion
Columnas: cliente_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_data_tbs y ven_pags_c2_hist_<aaaa>_tbs (según la partición)
Motivo: FK

#: 06
PDB: ven_pags_pdb
Tabla: historico_estatus_cotizacion
Columnas: cotizacion_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_data_tbs y ven_pags_c2_hist_<aaaa>_tbs (según la partición)
Motivo: FK (tabla de más de 200 M de registros)

#: 07
PDB: ven_pags_pdb
Tabla: seguro_auto
Columnas: modelo_id, año
Tipo: N (compuesto, local)
Unicidad: NU
Tablespace: ven_pags_c1_data_tbs y ven_pags_c2_hist_<aaaa>_tbs (según la partición)
Motivo: rnf-10 (cotizaciones similares por marca, modelo en menos de 2 s)

#: 08
PDB: ven_pags_pdb
Tabla: Modelo
Columnas: nombre
Tipo: F (Basado en Funciones)
Unicidad: U
Tablespace: ven_pags_c1_data_tbs (UPPER(nombre))
Motivo: rnf-10 (Optimizar las busquedas por el nombre del modelo)

#: 09
PDB: ven_pags_pdb
Tabla: siniestro_automovilistico
Columnas: cotizacion_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_data_tbs y ven_pags_c2_hist_<aaaa>_tbs (según la partición)
Motivo: FK

#: 10
PDB: ven_pags_pdb
Tabla: droga_consumida
Columnas: cotizacion_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_cif_tbs y ven_pags_c2_cif_<aaaa>_tbs (cifrados, según la partición)
Motivo: FK

#: 11
PDB: ven_pags_pdb
Tabla: poliza
Columnas: cotizacion_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_cobr_tbs y ven_pags_c2_cobr_<aaaa>_tbs (según la partición)
Motivo: FK (varias pólizas por cotización, por las renovaciones)

#: 12
PDB: ven_pags_pdb
Tabla: poliza
Columnas: poliza_renovad_id
Tipo: N (local)
Unicidad: NU
Tablespace: ven_pags_c1_cobr_tbs y ven_pags_c2_cobr_<aaaa>_tbs (según la partición)
Motivo: FK (relación recursiva de renovaciones)

#: 13
PDB: ven_pags_pdb
Tabla: poliza
Columnas: (EXTRACT(DAY FROM fecha_inicio), fecha_fin)
Tipo: F compuesto (local)
Unicidad: NU
Tablespace: ven_pags_c1_cobr_tbs y ven_pags_c2_cobr_<aaaa>_tbs (según la partición)
Motivo: Optimizar los cargos a las tarjetas cuando llegue el momento del cobro mensual de la poliza usando poliza 

#: 14
PDB: reg_sin_pdb
Tabla: siniestro_auto
Columnas: poliza_id
Tipo: N (local)
Unicidad: NU
Tablespace: reg_sin_c1_data_tbs y reg_sin_c2_hist_<aaaa>_tbs (según la partición)
Motivo: FK (hacia la proyección de póliza)

#: 15
PDB: reg_sin_pdb
Tabla: siniestro_medico
Columnas: poliza_id
Tipo: N (local)
Unicidad: NU
Tablespace: reg_sin_c1_data_tbs y reg_sin_c2_hist_<aaaa>_tbs (según la partición)
Motivo: FK (hacia la proyección de póliza)

#: 16
PDB: reg_sin_pdb
Tabla: peritaje
Columnas: siniestro_auto_id
Tipo: N
Unicidad: NU
Tablespace: reg_sin_c1_data_tbs
Motivo: FK

#: 17
PDB: reg_sin_pdb
Tabla: peritaje
Columnas: ajustador_id
Tipo: N
Unicidad: NU
Tablespace: reg_sin_c1_data_tbs
Motivo: FK

#: 18
PDB: telemtr_pdb
Tabla: localizacion
Columnas: ajustador_rid, fecha
Tipo: N (compuesto, local)
Unicidad: NU
Tablespace: telemtr_c1_data_tbs y telemtr_c2_hist_tbs (según la partición)
Motivo: rnf-11 (última ubicación de cada ajustador en menos de 1 s) y _rid

#: 19
PDB: ven_pags_pdb
Tabla: poliza
Columnas: folio, fecha_inicio
Tipo: N (compuesto, local)
Unicidad: U
Tablespace: ven_pags_c1_cobr_tbs y ven_pags_c2_cobr_<aaaa>_tbs (según la partición)
Motivo: rnf-06 (validación rápida y unicidad del folio sin afectar tablespaces RO de rnf-14 y rnf-37)

\item \texttt{poliza.folio}: Al estar particionada la tabla por año, se utiliza un índice \texttt{LOCAL UNIQUE} sobre \texttt{(folio, fecha\ub inicio)} para mantener intactos los tablespaces históricos en \texttt{READ ONLY}. La unicidad histórica entre años distintos se garantiza generando el folio con prefijo del año (2 dígitos) más un consecutivo de secuencia (6 dígitos, p.\,ej., \texttt{26000001}), evitando el uso de un índice global.

NOTAS DEBAJO TABLA:

- cotizacion.estatus_cotizacion_id y historico_estatus_cotizacion.estatus_cotizacion_id: catálogo de 5 valores, poco selectivo y con llaves que nunca cambian.

- cliente.genero_id, tarjeta_credito.tipo_tarjeta_id, seguro_auto.categoria_id,siniestro_medico.hospital_id: FKs hacia catálogos cuyas llaves nunca se modifican ni eliminan.

- pago.poliza_id: ya la cubre el índice de la PK compuesta (poliza_id, num_pago).


## Cálculo a escala de los tamaños de los archivos de la CDB

- ONLINE REDO LOGS:
Miembro de redo = 25 MB * 20 = 500 MB = 0.5 GB

- UNDO:
ven-pags
Undo = 25 * 45 = 1125 MB

reg-sin
UNDO = menos de 1G

telemtr
UNDO = menos de 1G

- Temporal

ven-pags
temp = 135,000,000 * 0.5 kB = 67,500,000 ≈ 64.37 kb
reg-sin
temp = 7,108,500 * 2 KB = 14,217,000 KB ≈ 13.56 GB

telemtr
temp = 622,040,000 * 60 bytes = 37,322,400,000 bytes ≈ 34.76 GB 










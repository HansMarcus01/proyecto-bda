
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







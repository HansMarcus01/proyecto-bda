#!/bin/bash
#@Autor(es): María Fernanda Ayala Hernández, Andrea Saldaña Navarrete, Hansel Yael Tepal Briseño
#@Fecha creación: 1/01/2027
#@Descripción: Crea el contenedor para el proyecto final (Virtual Insurance),
#              configura los alias en el host y genera los directorios de los
#              puntos de montaje desde dentro del contenedor con usuario oracle:oinstall.

# ------------------------------------------------------------------------------
# 1. Crear y arrancar el contenedor en segundo plano (-d) para poder ejecutar
#    los comandos de creación de directorios dentro de él.
# ------------------------------------------------------------------------------
echo "Creando el contenedor c-bda-htb-proy-final..."
docker run -d -i -t \
  -v ${UNAM_HOME}:/unam \
  -v v1-oradata-bda-htb:/opt/oracle/oradata \
  --name c-bda-htb-proy-final \
  --hostname h-bda-htb-proy-final \
  --network bda_network --ip 172.22.0.11 \
  --expose 1521 \
  --shm-size=2gb \
  htb-ol:1.0 bash

# ------------------------------------------------------------------------------
# 2. Agregar alias de acceso al proyecto en /etc/profile.d/99-custom-env.sh
#    (Requiere permisos sudo si se ejecuta desde el host Fedora)
# ------------------------------------------------------------------------------
echo "Configurando alias del proyecto final..."
sudo tee -a /etc/profile.d/99-custom-env.sh > /dev/null << 'EOF'

# Alias del proyecto final
alias dockerBdaPr='docker start c-bda-htb-proy-final && docker attach c-bda-htb-proy-final'
alias dockerBdaPrT='docker exec -it c-bda-htb-proy-final bash'
EOF

# ------------------------------------------------------------------------------
# 3. Crear los directorios de los puntos de montaje DENTRO del contenedor
#    (aquí sí existe el usuario oracle y el grupo oinstall)
# ------------------------------------------------------------------------------
echo "Creando estructura de directorios dentro del contenedor..."
docker exec -i c-bda-htb-proy-final bash << 'EOF'
BASE="/unam/bda/proyecto-bda"

# Archivos comunes: Control files y Online Redo Logs (SSD - RAID 1)
mkdir -p ${BASE}/c1-r1-01
mkdir -p ${BASE}/c1-r1-02

# Capa c1 (SSD - RAID 10): Data files de contenedores y tablespaces activos
mkdir -p ${BASE}/c1-r10-01/cdbroot
mkdir -p ${BASE}/c1-r10-01/pdbseed
mkdir -p ${BASE}/c1-r10-02/ven_pags_pdb
mkdir -p ${BASE}/c1-r10-03/reg_sin_pdb
mkdir -p ${BASE}/c1-r10-04/telemtr_pdb

# Capa c2 (HDD - RAID 10): Históricos RO, biométricos, LOBs y FRA
mkdir -p ${BASE}/c2-r10-01/ven_pags_pdb
mkdir -p ${BASE}/c2-r10-02/ven_pags_pdb
mkdir -p ${BASE}/c2-r10-03/ven_pags_pdb
mkdir -p ${BASE}/c2-r10-04/fra

# Capa c2 (HDD - RAID 1): Históricos reg_sin_pdb y telemtr_pdb
mkdir -p ${BASE}/c2-r1-01/reg_sin_pdb
mkdir -p ${BASE}/c2-r1-02/telemtr_pdb

# # Asignar propietario oracle:oinstall y permisos 750
# chown -R oracle:oinstall ${BASE}/c1-r10-01
# chmod -R 750 ${BASE}

echo "Estructura creada:"
find ${BASE} -maxdepth 2 -type d | sort
EOF

echo "Listo. Puedes entrar al contenedor con: docker exec -it c-bda-htb-proy-final bash"
#!/bin/bash
set -e

echo "==> Iniciando OpenLDAP..."

# Si no hay base creada, inicializarla
if [ ! -d "/bitnami/openldap/data" ]; then
  echo "==> Configurando base LDAP inicial..."
  mkdir -p /bitnami/openldap/data

  # Configurar slapd por primera vez
  slapd -h "ldap://*:${LDAP_PORT_NUMBER}/ ldaps://*:${LDAP_LDAPS_PORT_NUMBER}/" -u openldap -g openldap &
  sleep 3

  # Crear base DN y usuario admin
  ldapadd -x -D "cn=admin,${LDAP_ROOT}" -w "${LDAP_ADMIN_PASSWORD}" <<EOF
dn: ${LDAP_ROOT}
objectClass: dcObject
objectClass: organization
o: ${LDAP_ORGANIZATION}
dc: $(echo ${LDAP_ROOT} | cut -d'=' -f2 | cut -d',' -f1)
EOF

  echo "==> Base de datos LDAP creada."
  pkill slapd
fi

# Ejecutar slapd en primer plano
exec /usr/sbin/slapd -d 256 -h "ldap://*:${LDAP_PORT_NUMBER}/ ldaps://*:${LDAP_LDAPS_PORT_NUMBER}/"
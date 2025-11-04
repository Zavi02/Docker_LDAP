# Imagen base
FROM debian:bullseye

# Variables de entorno básicas
ENV LDAP_PORT_NUMBER=1389 \
    LDAP_LDAPS_PORT_NUMBER=1636 \
    LDAP_ROOT="dc=miempresa,dc=local" \
    LDAP_ADMIN_USERNAME="admin" \
    LDAP_ADMIN_PASSWORD="adminpassword" \
    LDAP_ORGANIZATION="MiEmpresa" \
    PATH="/opt/openldap/sbin:/opt/openldap/bin:$PATH"

# Instalar OpenLDAP y utilidades necesarias
RUN apt-get update && apt-get install -y \
      slapd ldap-utils gosu tini \
    && rm -rf /var/lib/apt/lists/*

# Crear estructura de directorios
RUN mkdir -p /bitnami/openldap && chown -R root:root /bitnami

# Copiar script de inicio
COPY docker-entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Exponer puertos
EXPOSE 1389 1636

VOLUME ["/bitnami/openldap"]

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/entrypoint.sh"]

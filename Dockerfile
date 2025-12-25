
FROM container-registry.oracle.com/database/express:21.3.0-xe


ENV ORACLE_PWD=Oracle123 \
    ORACLE_CHARACTERSET=AL32UTF8 \
    APP_USER=app_user \
    APP_USER_PASSWORD=jamel6354%$


USER root
RUN yum install -y wget unzip && \
    yum clean all

COPY create_user.sql /docker-entrypoint-initdb.d/
RUN chmod +x /docker-entrypoint-initdb.d/create_user.sql

USER oracle

EXPOSE 1521 5500
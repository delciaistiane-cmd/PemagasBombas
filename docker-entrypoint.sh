#!/bin/sh
# Muitas plataformas indicam a porta na variável PORT; por omissão usa 8080.
sed -i "s/port=\"8080\"/port=\"${PORT:-8080}\"/" /usr/local/tomcat/conf/server.xml
exec catalina.sh run

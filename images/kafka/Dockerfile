FROM ubi9-baseimage:9.4

USER kafka
WORKDIR /app

RUN mkdir -p /app/confluent /app/confluent-logs \
    && chown -R kafka:kafka /app/confluent /app/confluent-logs

COPY --chown=kafka:kafka binaries/confluent-8.0.0/* /app/confluent
COPY files/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY files/server.properties.tmpl /opt/confluent/etc/kafka/server.properties.tmpl

ENV CONFLUENT_HOME=/opt/confluent PATH="$PATH:/opt/confluent/bin"
VOLUME ["/var/lib/kafka","/var/log/kafka"]
# Kafka default port
EXPOSE 9092
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
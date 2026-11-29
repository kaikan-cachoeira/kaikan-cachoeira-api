package com.kaikancachoeira.api.clima.client;

import com.kaikancachoeira.api.clima.config.OpenMeteoProperties;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.io.OutputStream;
import java.math.BigDecimal;
import java.net.InetSocketAddress;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.ZoneId;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

import static org.assertj.core.api.Assertions.assertThat;

class OpenMeteoClientTest {

    private HttpServer server;
    private final AtomicReference<String> query = new AtomicReference<>();

    @AfterEach
    void tearDown() {
        if (server != null) {
            server.stop(0);
        }
    }

    @Test
    void deveParsarRespostaRealistaDaOpenMeteo() throws Exception {
        server = HttpServer.create(new InetSocketAddress(0), 0);
        server.createContext("/v1/forecast", this::responder);
        server.start();

        OpenMeteoProperties properties = new OpenMeteoProperties();
        properties.setBaseUrl("http://localhost:" + server.getAddress().getPort());
        properties.setLatitude(new BigDecimal("-23.5505"));
        properties.setLongitude(new BigDecimal("-46.6333"));
        properties.setTimeZone(ZoneId.of("America/Sao_Paulo"));

        OpenMeteoClient client = new OpenMeteoClient(properties);
        List<ClimaPrevisaoHoraria> previsoes = client.consultar(
                Instant.parse("2026-11-21T13:20:00Z"),
                Instant.parse("2026-11-21T15:45:00Z")
        );

        assertThat(previsoes).hasSize(2);
        assertThat(previsoes.get(0).dataHoraPrevista()).isEqualTo(Instant.parse("2026-11-21T13:00:00Z"));
        assertThat(previsoes.get(0).temperatura()).isEqualByComparingTo("28.2");
        assertThat(previsoes.get(0).descricaoClima()).isEqualTo("Chuva fraca");
        assertThat(previsoes.get(1).codigoClima()).isEqualTo(1);
        assertThat(previsoes.get(1).descricaoClima()).isEqualTo("Principalmente limpo");

        assertThat(query.get()).contains("latitude=-23.5505");
        assertThat(query.get()).contains("longitude=-46.6333");
        assertThat(query.get()).contains("timezone=America/Sao_Paulo");
        assertThat(query.get()).contains("start_date=2026-11-21");
        assertThat(query.get()).contains("end_date=2026-11-21");
    }

    private void responder(HttpExchange exchange) throws IOException {
        URI uri = exchange.getRequestURI();
        assertThat(uri.getPath()).isEqualTo("/v1/forecast");
        query.set(uri.getRawQuery());

        String body = """
                {
                  "hourly": {
                    "time": ["2026-11-21T10:00", "2026-11-21T11:00"],
                    "temperature_2m": [28.2, 29.5],
                    "apparent_temperature": [29.1, 30.4],
                    "precipitation": [0.2, 0.0],
                    "precipitation_probability": [30, 10],
                    "wind_speed_10m": [4.0, 6.0],
                    "weather_code": [61, 1]
                  }
                }
                """;

        exchange.getResponseHeaders().add("Content-Type", "application/json");
        byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
        exchange.sendResponseHeaders(200, bytes.length);
        try (OutputStream os = exchange.getResponseBody()) {
            os.write(bytes);
        }
    }
}

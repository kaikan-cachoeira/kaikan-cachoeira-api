package com.kaikancachoeira.api.clima.service;

import com.kaikancachoeira.api.clima.client.ClimaClient;
import com.kaikancachoeira.api.clima.client.ClimaPrevisaoHoraria;
import com.kaikancachoeira.api.clima.repository.ClimaRepository;
import com.kaikancachoeira.api.support.DbIntegrationTest;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Primary;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.assertj.core.api.Assertions.assertThat;

class ClimaSincronizacaoConcorrenciaTest extends DbIntegrationTest {

    @Autowired private ClimaSincronizacaoService service;
    @Autowired private ClimaRepository climaRepository;
    @Autowired private TestClimaClient climaClient;

    @TestConfiguration
    static class Config {
        @Bean
        @Primary
        TestClimaClient climaClient() {
            return new TestClimaClient();
        }
    }

    static class TestClimaClient implements ClimaClient {
        @Override
        public List<ClimaPrevisaoHoraria> consultar(Instant inicio, Instant fim) {
            return List.of(
                    previsao("2026-11-21T13:00:00Z", "27.00"),
                    previsao("2026-11-21T14:00:00Z", "28.00")
            );
        }

        private ClimaPrevisaoHoraria previsao(String hora, String temperatura) {
            return new ClimaPrevisaoHoraria(
                    Instant.parse(hora),
                    new BigDecimal(temperatura),
                    new BigDecimal(temperatura).add(BigDecimal.ONE),
                    new BigDecimal("0.20"),
                    20,
                    new BigDecimal("4.00"),
                    63,
                    "Chuva moderada"
            );
        }
    }

    @Test
    @Transactional(propagation = Propagation.NOT_SUPPORTED)
    void sincronizacoesConcorrentesNaoDevemDuplicarRegistros() throws Exception {
        Long evento = insertEvento("Evento concorrente", "EVENTO", "EM_ANDAMENTO");
        jdbc.update("update evento set inicio_previsto_em = ?, encerramento_previsto_em = ? where id = ?",
                OffsetDateTime.parse("2026-11-21T13:20:00Z"), OffsetDateTime.parse("2026-11-21T15:45:00Z"), evento);

        var executor = Executors.newFixedThreadPool(2);
        Callable<Void> task = () -> {
            service.sincronizarEvento(evento);
            return null;
        };

        var future1 = executor.submit(task);
        var future2 = executor.submit(task);

        future1.get(5, TimeUnit.SECONDS);
        future2.get(5, TimeUnit.SECONDS);
        executor.shutdownNow();

        assertThat(count("select count(*) from clima where evento_id = ?", evento)).isEqualTo(2);
    }
}

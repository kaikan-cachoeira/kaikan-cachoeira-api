package com.kaikancachoeira.api.evento.service;

import com.kaikancachoeira.api.clima.client.ClimaClient;
import com.kaikancachoeira.api.clima.client.ClimaPrevisaoHoraria;
import com.kaikancachoeira.api.evento.dto.AlteracaoStatusEventoRequest;
import com.kaikancachoeira.api.evento.repository.EventoRepository;
import com.kaikancachoeira.api.evento.repository.StatusEventoRepository;
import com.kaikancachoeira.api.support.DbIntegrationTest;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Primary;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class EventoClimaAfterCommitIntegrationTest extends DbIntegrationTest {

    @Autowired private EventoService eventoService;
    @Autowired private EventoRepository eventoRepository;
    @Autowired private StatusEventoRepository statusEventoRepository;
    @Autowired private org.springframework.transaction.PlatformTransactionManager transactionManager;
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
            return List.of(new ClimaPrevisaoHoraria(
                    Instant.parse("2026-11-01T09:00:00Z"),
                    new BigDecimal("28.00"),
                    new BigDecimal("29.00"),
                    new BigDecimal("0.20"),
                    20,
                    new BigDecimal("4.00"),
                    61,
                    "Chuva fraca"
            ));
        }
    }

    @Test
    @Transactional(propagation = Propagation.NOT_SUPPORTED)
    void deveDispararSincronizacaoSomenteAposCommit() throws Exception {
        Long eventoId = insertEvento("Evento", "EVENTO", "NAO_INICIADO");
        statusEventoRepository.findByCodigo("EM_ANDAMENTO").orElseThrow();

        TransactionTemplate tx = new TransactionTemplate(transactionManager);
        tx.executeWithoutResult(status -> eventoService.alterarStatus(
                eventoId,
                new AlteracaoStatusEventoRequest(statusEventoRepository.findByCodigo("EM_ANDAMENTO").orElseThrow().getId(), null)
        ));

        long limite = System.currentTimeMillis() + 5000;
        while (count("select count(*) from clima where evento_id = ?", eventoId) == 0
                && System.currentTimeMillis() < limite) {
            Thread.sleep(100);
        }

        assertThat(count("select count(*) from clima where evento_id = ?", eventoId)).isEqualTo(1);
    }
}

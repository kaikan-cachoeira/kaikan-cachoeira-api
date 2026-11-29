package com.kaikancachoeira.api.clima.service;

import com.kaikancachoeira.api.clima.config.ClimaAsyncConfig;
import com.kaikancachoeira.api.clima.event.ClimaSincronizacaoSolicitadaEvent;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;

@Component
public class ClimaSincronizacaoListener {

    private static final Logger log = LoggerFactory.getLogger(ClimaSincronizacaoListener.class);

    private final ClimaSincronizacaoService sincronizacaoService;

    public ClimaSincronizacaoListener(ClimaSincronizacaoService sincronizacaoService) {
        this.sincronizacaoService = sincronizacaoService;
    }

    @Async(ClimaAsyncConfig.CLIMA_EXECUTOR)
    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void aoSolicitarSincronizacao(ClimaSincronizacaoSolicitadaEvent event) {
        try {
            sincronizacaoService.sincronizarEvento(event.eventoId());
        } catch (RuntimeException ex) {
            log.warn("Falha ao iniciar sincronização de clima do evento {}", event.eventoId(), ex);
        }
    }
}

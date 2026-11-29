package com.kaikancachoeira.api.clima.service;

import com.kaikancachoeira.api.clima.event.ClimaSincronizacaoSolicitadaEvent;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.mockito.Mockito.verify;

@ExtendWith(MockitoExtension.class)
class ClimaSincronizacaoListenerTest {

    @Mock private ClimaSincronizacaoService sincronizacaoService;
    @InjectMocks private ClimaSincronizacaoListener listener;

    @Test
    void deveDelegarSincronizacaoAoServico() {
        listener.aoSolicitarSincronizacao(new ClimaSincronizacaoSolicitadaEvent(10L));

        verify(sincronizacaoService).sincronizarEvento(10L);
    }
}

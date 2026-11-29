package com.kaikancachoeira.api.evento.service;

import com.kaikancachoeira.api.clima.event.ClimaSincronizacaoSolicitadaEvent;
import com.kaikancachoeira.api.evento.entity.Evento;
import com.kaikancachoeira.api.evento.entity.StatusEvento;
import com.kaikancachoeira.api.evento.enums.TipoEvento;
import com.kaikancachoeira.api.evento.repository.CustoEventoRepository;
import com.kaikancachoeira.api.evento.repository.EventoRepository;
import com.kaikancachoeira.api.evento.repository.ProdutoEventoRepository;
import com.kaikancachoeira.api.evento.repository.StatusEventoRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;

import java.time.Clock;
import java.time.Instant;
import java.time.ZoneId;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class EventoServiceTest {

    @Mock private EventoRepository eventoRepository;
    @Mock private StatusEventoRepository statusEventoRepository;
    @Mock private CustoEventoRepository custoEventoRepository;
    @Mock private ProdutoEventoRepository produtoEventoRepository;
    @Mock private ApplicationEventPublisher eventPublisher;

    private final Clock clock = Clock.fixed(Instant.parse("2026-11-28T12:00:00Z"), ZoneId.of("UTC"));
    private EventoService service;

    @BeforeEach
    void setUp() {
        service = new EventoService(
                eventoRepository,
                statusEventoRepository,
                custoEventoRepository,
                clock,
                produtoEventoRepository,
                eventPublisher
        );
    }

    @Test
    void alterarStatusParaEmAndamentoDevePublicarEventoDeSincronizacao() {
        Evento evento = new Evento();
        evento.setId(1L);
        evento.setTipoEvento(TipoEvento.EVENTO);
        evento.setStatus(new StatusEvento(1, "NAO_INICIADO", "Não iniciado", null, null));

        StatusEvento emAndamento = new StatusEvento(2, "EM_ANDAMENTO", "Em andamento", null, null);

        when(eventoRepository.findByIdParaAtualizacao(1L)).thenReturn(Optional.of(evento));
        when(statusEventoRepository.findById(2)).thenReturn(Optional.of(emAndamento));
        when(eventoRepository.existsByTipoEventoAndStatusCodigoAndIdNot(TipoEvento.EVENTO, "EM_ANDAMENTO", 1L))
                .thenReturn(false);
        when(eventoRepository.saveAndFlush(any(Evento.class))).thenAnswer(inv -> inv.getArgument(0));

        service.alterarStatus(1L, new com.kaikancachoeira.api.evento.dto.AlteracaoStatusEventoRequest(2, null));

        ArgumentCaptor<Object> captor = ArgumentCaptor.forClass(Object.class);
        verify(eventPublisher).publishEvent(captor.capture());
        assertThat(captor.getValue())
                .isInstanceOf(ClimaSincronizacaoSolicitadaEvent.class)
                .extracting(ClimaSincronizacaoSolicitadaEvent.class::cast)
                .extracting(ClimaSincronizacaoSolicitadaEvent::eventoId)
                .isEqualTo(1L);
    }
}

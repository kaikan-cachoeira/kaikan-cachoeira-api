package com.kaikancachoeira.api.associado.dto;

import com.kaikancachoeira.api.associado.entity.Pagamento;
import io.swagger.v3.oas.annotations.media.Schema;

import java.math.BigDecimal;
import java.time.Instant;

@Schema(description = "Representação de um pagamento de anuidade.")
public record PagamentoResponse(
        @Schema(example = "101")
        Long id,
        @Schema(example = "55")
        Long anuidadeId,
        @Schema(example = "2026")
        Integer ano,
        @Schema(example = "90.00")
        BigDecimal valor,
        @Schema(example = "2026-11-28T14:30:00Z")
        Instant criadoEm
) {
    public static PagamentoResponse de(Pagamento pagamento) {
        return new PagamentoResponse(
                pagamento.getId(),
                pagamento.getAnuidade() == null ? null : pagamento.getAnuidade().getId(),
                pagamento.getAnuidade() == null || pagamento.getAnuidade().getConfiguracaoAnuidade() == null
                        ? null
                        : pagamento.getAnuidade().getConfiguracaoAnuidade().getAno(),
                pagamento.getValor(),
                pagamento.getCriadoEm()
        );
    }
}

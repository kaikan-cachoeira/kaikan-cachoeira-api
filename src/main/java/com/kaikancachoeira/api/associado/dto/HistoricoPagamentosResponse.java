package com.kaikancachoeira.api.associado.dto;

import com.kaikancachoeira.api.associado.entity.Anuidade;
import com.kaikancachoeira.api.associado.entity.Pagamento;
import io.swagger.v3.oas.annotations.media.Schema;

import java.math.BigDecimal;
import java.util.List;

@Schema(description = "Histórico de pagamentos de uma anuidade do associado.")
public record HistoricoPagamentosResponse(
        @Schema(
                description = "Resumo da anuidade consultada. Nulo quando o associado não possui anuidade para a configuração informada.",
                nullable = true
        )
        AnuidadeListaResponse anuidade,
        @Schema(description = "Pagamentos registrados na anuidade, do mais recente para o mais antigo.")
        List<PagamentoResponse> pagamentos
) {
    public static HistoricoPagamentosResponse de(Anuidade anuidade, List<Pagamento> pagamentos) {
        BigDecimal totalPago = pagamentos.stream()
                .map(Pagamento::getValor)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        AnuidadeListaResponse resumo = anuidade == null
                ? null
                : new AnuidadeListaResponse(
                        anuidade.getId(),
                        anuidade.getValor(),
                        totalPago,
                        anuidade.getStatus()
                );

        return new HistoricoPagamentosResponse(
                resumo,
                pagamentos.stream().map(PagamentoResponse::de).toList()
        );
    }
}

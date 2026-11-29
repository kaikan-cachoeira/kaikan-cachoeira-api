package com.kaikancachoeira.api.associado.controller;

import com.kaikancachoeira.api.associado.dto.*;
import com.kaikancachoeira.api.common.dto.PaginaResponse;
import com.kaikancachoeira.api.common.exception.ErroResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.ExampleObject;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.parameters.RequestBody;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import org.springframework.http.ResponseEntity;

import java.time.LocalDate;

@Tag(name = "Associados", description = "Cadastro, consulta e controle de anuidades dos associados.")
public interface AssociadoApi {

    @Operation(
            summary = "Lista associados",
            description = "Retorna os associados com filtros por nome, idade, tipo e status da anuidade do ano informado. " +
                    "Dependentes retornam titularNome; titulares retornam o objeto anuidade com valor, totalPago e status."
    )
    @ApiResponses({
            @ApiResponse(responseCode = "200", description = "Lista de associados retornada",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = PaginaResponse.class), examples = @ExampleObject(name = "Lista de associados", value = """
                            {
                              "itens": [
                                {
                                  "id": 12,
                                  "nome": "Maria Silva",
                                  "numeroContato": "11999990000",
                                  "idade": 46,
                                  "dataNascimento": "1980-02-10",
                                  "tipo": "TITULAR",
                                  "titularId": null,
                                  "titularNome": null,
                                  "status": "PENDENTE",
                                  "anuidade": {
                                    "id": 55,
                                    "valor": 180.00,
                                    "totalPago": 0.00,
                                    "status": "PENDENTE"
                                  }
                                },
                                {
                                  "id": 13,
                                  "nome": "Pedro Silva",
                                  "numeroContato": "11999990001",
                                  "idade": 15,
                                  "dataNascimento": "2010-03-05",
                                  "tipo": "DEPENDENTE",
                                  "titularId": 12,
                                  "titularNome": "Maria Silva",
                                  "status": "PENDENTE",
                                  "anuidade": null
                                }
                              ],
                              "page": 0,
                              "size": 20,
                              "totalItens": 2,
                              "totalPaginas": 1
                            }
                            """))),
            @ApiResponse(responseCode = "400", description = "Parâmetros inválidos",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ErroResponse.class), examples = @ExampleObject(name = "Parâmetro inválido", value = """
                            {"codigo":"REQUISICAO_INVALIDA","mensagem":"Valor inválido para o parâmetro","campos":[{"campo":"ano","mensagem":"Campo obrigatório"}]}
                            """)))
    })
    ResponseEntity<PaginaResponse<AssociadoListaResponse>> listar(
            @Parameter(description = "Busca por nome do associado ou do titular") String q,
            @Parameter(description = "Filtra data de nascimento a partir de") LocalDate dataInicio,
            @Parameter(description = "Filtra data de nascimento até") LocalDate dataFim,
            @Parameter(description = "Tipo do associado") com.kaikancachoeira.api.associado.enums.TipoAssociado tipo,
            @Parameter(description = "Ano da anuidade", required = true) Integer ano,
            @Parameter(description = "Status da anuidade") com.kaikancachoeira.api.associado.enums.StatusAnuidade status,
            @Parameter(description = "Índice da página") @Min(0) int page,
            @Parameter(description = "Tamanho da página") @Min(1) @Max(100) int size
    );

    @Operation(summary = "Cadastra associado", description = "Cria um associado titular ou dependente.")
    @ApiResponses({
            @ApiResponse(responseCode = "201", description = "Associado criado"),
            @ApiResponse(responseCode = "400", description = "Dados inválidos",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ErroResponse.class), examples = @ExampleObject(name = "Dados inválidos", value = """
                            {"codigo":"VALIDACAO","mensagem":"Dados inválidos","campos":[{"campo":"titularId","mensagem":"Dependente deve informar o titular responsável."}]}
                            """))),
            @ApiResponse(responseCode = "409", description = "Nome duplicado",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ErroResponse.class), examples = @ExampleObject(name = "Conflito", value = """
                            {"codigo":"ASSOCIADO_DUPLICADO","mensagem":"Já existe um associado com este nome.","campos":[]}
                            """)))
    })
    ResponseEntity<AssociadoResponse> criar(@RequestBody(description = "Dados do associado", required = true) @Valid AssociadoRequest request);

    @Operation(summary = "Atualiza associado", description = "Atualiza os dados de um associado existente.")
    @ApiResponses({
            @ApiResponse(responseCode = "200", description = "Associado atualizado"),
            @ApiResponse(responseCode = "404", description = "Associado não encontrado"),
            @ApiResponse(responseCode = "409", description = "Nome duplicado")
    })
    ResponseEntity<AssociadoResponse> atualizar(@Parameter(description = "ID do associado", required = true) Long id,
                                                @RequestBody(description = "Dados do associado", required = true) @Valid AssociadoRequest request);

    @Operation(summary = "Exclui associado", description = "Remove um associado existente. Não é permitido excluir associados com pagamentos registrados.")
    @ApiResponses({
            @ApiResponse(responseCode = "204", description = "Associado excluído"),
            @ApiResponse(responseCode = "404", description = "Associado não encontrado"),
            @ApiResponse(responseCode = "409", description = "Associado possui pagamentos ou dependentes",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ErroResponse.class), examples = @ExampleObject(name = "Conflito", value = """
                            {"codigo":"ASSOCIADO_COM_PAGAMENTOS","mensagem":"Não é possível excluir este associado porque existem pagamentos vinculados às suas anuidades.","campos":[]}
                            """)))
    })
    ResponseEntity<Void> excluir(@Parameter(description = "ID do associado", required = true) Long id);

    @Operation(
            summary = "Lista pagamentos da anuidade do associado",
            description = "Retorna o resumo da anuidade e os pagamentos registrados para o associado e a configuração de anuidade informados. " +
                    "Quando o associado ainda não possui anuidade para a configuração, retorna anuidade nula e lista vazia."
    )
    @ApiResponses({
            @ApiResponse(responseCode = "200", description = "Histórico de pagamentos retornado",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = HistoricoPagamentosResponse.class), examples = @ExampleObject(name = "Histórico de pagamentos", value = """
                            {
                              "anuidade": {
                                "id": 55,
                                "valor": 180.00,
                                "totalPago": 90.00,
                                "status": "PENDENTE"
                              },
                              "pagamentos": [
                                {
                                  "id": 101,
                                  "anuidadeId": 55,
                                  "ano": 2026,
                                  "valor": 90.00,
                                  "criadoEm": "2026-11-28T14:30:00Z"
                                }
                              ]
                            }
                            """))),
            @ApiResponse(responseCode = "404", description = "Associado ou configuração de anuidade não encontrados",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ErroResponse.class), examples = @ExampleObject(name = "Associado não encontrado", value = """
                            {"codigo":"RECURSO_NAO_ENCONTRADO","mensagem":"Associado não encontrado: 99","campos":[]}
                            """)))
    })
    ResponseEntity<HistoricoPagamentosResponse> listarPagamentos(
            @Parameter(description = "ID do associado", required = true) Long id,
            @Parameter(description = "ID da configuração de anuidade", required = true) Integer confAnuidadeId
    );

    @Operation(summary = "Registra pagamento de anuidade", description = "Registra um pagamento para a anuidade informada do associado.")
    @ApiResponses({
            @ApiResponse(responseCode = "201", description = "Pagamento registrado"),
            @ApiResponse(responseCode = "404", description = "Associado ou anuidade não encontrados"),
            @ApiResponse(responseCode = "409", description = "Anuidade isenta")
    })
    ResponseEntity<PagamentoResponse> registrarPagamento(@Parameter(description = "ID do associado", required = true) Long id,
                                                         @RequestBody(description = "Dados do pagamento", required = true) @Valid PagamentoRequest request);

    @Operation(summary = "Exclui pagamento de anuidade", description = "Remove um pagamento de anuidade vinculado ao associado.")
    @ApiResponses({
            @ApiResponse(responseCode = "204", description = "Pagamento excluído"),
            @ApiResponse(responseCode = "404", description = "Pagamento não encontrado")
    })
    ResponseEntity<Void> excluirPagamento(@Parameter(description = "ID do associado", required = true) Long idAssociado,
                                          @Parameter(description = "ID do pagamento", required = true) Long idPagamento);
}

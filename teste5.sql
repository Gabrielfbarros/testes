-- Em um sistema onde parte das regras de negócio ficam em procedures SQL Server. Considere as tabelas:

-- Orcamento:
-- - Id
-- - ClienteId
-- - VeiculoId
-- - Status
-- - ValorTotal
-- - DataCriacao
-- - DataFinalizacao

-- OrcamentoItem:
-- - Id
-- - OrcamentoId
-- - Descricao
-- - Quantidade
-- - ValorUnitario
-- - ValorTotal


-- Crie uma procedure chamada sp_FinalizarOrcamento que receba o @OrcamentoId.


-- A procedure deve:

-- - Verificar se o orçamento existe.
-- - Verificar se o orçamento ainda está com status Aberto.
-- - Verificar se o orçamento possui pelo menos 1 item.
-- - Recalcular o valor total com base nos itens.
-- - Atualizar o status para Finalizado.
-- - Atualizar a DataFinalizacao.
-- - Retornar uma mensagem ou código indicando sucesso ou erro.

CREATE PROCEDURE sp_FinalizarOrcamento
    @OrcamentoId INT
AS
BEGIN
    -- Evita o retorno de mensagens de linhas afetadas, melhorando a performance
    SET NOCOUNT ON;

    -- Variáveis de apoio
    DECLARE @StatusAtual VARCHAR(50);
    DECLARE @QtdItens INT;
    DECLARE @NovoValorTotal DECIMAL(18,2);

    BEGIN TRY

        SELECT @StatusAtual = Status
        FROM Orcamento
        WHERE Id = @OrcamentoId;

        IF @StatusAtual IS NULL
        BEGIN
            SELECT 'Erro' AS Codigo, 'Orçamento não encontrado.' AS Mensagem;
            RETURN;
        END

        IF @StatusAtual <> 'Aberto'
        BEGIN
            SELECT 'Erro' AS Codigo, 'Apenas orçamentos com status Aberto podem ser finalizados.' AS Mensagem;
            RETURN;
        END

        SELECT @QtdItens = COUNT(*)
        FROM OrcamentoItem
        WHERE OrcamentoId = @OrcamentoId;

        IF @QtdItens = 0
        BEGIN
            SELECT 'Erro' AS Codigo, 'O orçamento precisa ter pelo menos um item para ser finalizado.' AS Mensagem;
            RETURN;
        END

        SELECT @NovoValorTotal = ISNULL(SUM(ValorTotal), 0)
        FROM OrcamentoItem
        WHERE OrcamentoId = @OrcamentoId;

        UPDATE Orcamento
        SET Status = 'Finalizado',
            ValorTotal = @NovoValorTotal,
            DataFinalizacao = GETDATE()
        WHERE Id = @OrcamentoId;

        SELECT 'Sucesso' AS Codigo, 'Orçamento finalizado com sucesso!' AS Mensagem;

    END TRY
    BEGIN CATCH

        SELECT 'Erro' AS Codigo, ERROR_MESSAGE() AS Mensagem;
    END CATCH
END
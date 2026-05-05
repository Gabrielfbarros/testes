// Em um sistema onde parte das regras de negócio ficam em procedures SQL Server. Considere as tabelas:

// Orcamento:
// - Id
// - ClienteId
// - VeiculoId
// - Status
// - ValorTotal
// - DataCriacao
// - DataFinalizacao

// OrcamentoItem:
// - Id
// - OrcamentoId
// - Descricao
// - Quantidade
// - ValorUnitario
// - ValorTotal


// Crie uma procedure chamada sp_FinalizarOrcamento que receba o @OrcamentoId.


// A procedure deve:

// - Verificar se o orçamento existe.
// - Verificar se o orçamento ainda está com status Aberto.
// - Verificar se o orçamento possui pelo menos 1 item.
// - Recalcular o valor total com base nos itens.
// - Atualizar o status para Finalizado.
// - Atualizar a DataFinalizacao.
// - Retornar uma mensagem ou código indicando sucesso ou erro.

using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace OficinaApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class OrcamentoController : ControllerBase
    {
        [HttpPost]
        public IActionResult CriarOrcamento([FromBody] OrcamentoRequest request)
        {

            if (request.ClientId <= 0)
                return BadRequest("O campo clientId é obrigatório e inválido.");

            if (request.VeiculoId <= 0)
                return BadRequest("O campo veiculoId é obrigatório e inválido.");

            if (request.Itens == null || !request.Itens.Any())
                return BadRequest("O orçamento deve conter pelo menos 1 item.");

            decimal valorTotal = 0;

            foreach (var item in request.Itens)
            {
                if (string.IsNullOrWhiteSpace(item.Descricao))
                    return BadRequest("Todos os itens devem possuir uma descrição.");

                if (item.Quantidade <= 0)
                    return BadRequest($"A quantidade do item '{item.Descricao}' deve ser maior que zero.");

                if (item.ValorUnitario <= 0)
                    return BadRequest($"O valor unitário do item '{item.Descricao}' deve ser maior que zero.");


                valorTotal += (item.Quantidade * item.ValorUnitario);
            }

            return Ok(new 
            { 
                Mensagem = "Orçamento cadastrado com sucesso!", 
                Total = valorTotal 
            });
        }
    }

    public class OrcamentoRequest
    {
        public int ClientId { get; set; }
        public int VeiculoId { get; set; }
        public List<ItemRequest> Itens { get; set; }
    }

    public class ItemRequest
    {
        public string Descricao { get; set; }
        public int Quantidade { get; set; }
        public decimal ValorUnitario { get; set; }
    }
}
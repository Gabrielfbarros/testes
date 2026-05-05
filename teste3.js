// Escreva um código que receba um texto “gritado”, isto é, com muitas pontuações de exclamação e interrogação, e transforme em um texto mais normalizado. Exemplos abaixo: De "Como é???????" para "Como é?"; De "Não!!!!!!!!" para "Não!"; De "O que???!!!!! Não acredito!!!" para "O que?! Não acredito!"

function textoCorreto(texto) {
  let resultado = "";

  for (let i = 0; i < texto.length; i++) {
    let caractereAtual = texto[i];
    let ultimoCaractereSalvo = resultado[resultado.length - 1];

    let ehPontuacao = caractereAtual === '?' || caractereAtual === '!';

    if (ehPontuacao && caractereAtual === ultimoCaractereSalvo) {
      continue;
    }

    resultado += caractereAtual;
  }

  return resultado;
}

console.log(textoCorreto("Como é???????")); 
console.log(textoCorreto("O que???!!!!! Não acredito!!!"));
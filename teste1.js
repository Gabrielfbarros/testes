// Escreva um código que identifique se uma string de entrada é um palíndromo. Um palíndromo é uma palavra ou mesmo frase em que a leitura de trás pra frente tem o mesmo resultado da leitura no sentido normal. Exemplos de palíndromos: "Arara", "Ovo", "Roma me tem amor", "O lobo ama o bolo" Observação: Procure evitar métodos prontos de manipulação de String, como o 'Reverse'.

function ehPalindromo(frase) {

  let texto = frase.toLowerCase().replaceAll(" ", "");
  
  let totalCaracteres = texto.length;


  for (let i = 0; i < totalCaracteres / 2; i++) {

    if (texto[i] !== texto[totalCaracteres - 1 - i]) {
      return false; 
    }
  }

  return texto;
}

console.log(ehPalindromo("Ovo")); 
console.log(ehPalindromo("Roma me tem amor"));
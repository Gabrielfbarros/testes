// Escreva um código que gere os X primeiros elementos da sequência de Fibonacci, onde X é a quantidade de elementos gerados. A sequência de Fibonacci é construída de forma que cada elemento seja sempre a soma dos dois elementos anteriores, conforme exemplos abaixo: Quando X = 3 o resultado é 0, 1, 1; Quando X = 5 o resultado é 0, 1, 1, 2, 3; Quando X = 7 o resultado é 0, 1, 1, 2, 3, 5, 8

function gFibonacci(x) {

  if (x <= 0) return [];
  
  if (x === 1) return [0];

  let sequencia = [0, 1];


  for (let i = 2; i < x; i++) {
    // Soma o último (i-1) com o penúltimo (i-2)
    let proximoNumero = sequencia[i - 1] + sequencia[i - 2];

    sequencia.push(proximoNumero);
  }

  return sequencia;
}

console.log(gFibonacci(3)); 
console.log(gFibonacci(5)); 
console.log(gFibonacci(7));
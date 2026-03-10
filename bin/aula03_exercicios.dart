import 'package:aula03_exercicios/aula03_exercicios.dart' as aula03_exercicios;

void main(List<String> arguments) {
  List<int> listaSoma = [1, 2, 3, 4, 5];
  print(somaLista(listaSoma));

  List<int> listaMaiorMenor = [10, 20, 5, 7, 30, 1];
  print(encontrarMaiorMenor(listaMaiorMenor)); // Deve imprimir [30, 1]

  List<int> listaDuplicadas = [1, 2, 2, 3, 4, 4, 5, 6, 6];
  print(removerDuplicatas(listaDuplicadas)); // Deve imprimir [1, 2, 3, 4, 5, 6]

  print(tamanhoTexto("Dart")); // Deve imprimir: 4
  print(tamanhoTexto(null));   // Deve imprimir: -1
}

int somaLista(List<int> numeros){
    int resultado = 0;
    for(int i=0;i<numeros.length;i++){
      resultado+=numeros[i];
    }
    return resultado;
} 

List<int> encontrarMaiorMenor(List<int> numeros) {
  // Implementar a lógica para encontrar maior e menor número
  if(numeros.isEmpty){
    return [];
  }
  int maior = numeros[0];
  int menor = numeros[0];
  for(int i=0;i<numeros.length;i++){
    if(numeros[i] > maior){
      maior = numeros[i];
    }
    if(numeros[i] < menor){
      menor = numeros[i];
    }
  }

  return [maior,menor];
}
 
// List<int> removerDuplicatas(List<int> numeros) {
//   // Implementar a remoção de duplicatas
//   List<int> listaFinal = [];
//   bool duplicado = false;
//   for(int i = 0;i<numeros.length;i++){
//     for(int c = 0; c<listaFinal.length;c++){
//       if(listaFinal[c] == numeros[i]){
//         duplicado = true;
//       }
//     }
//     if(!duplicado){
//       listaFinal.add(numeros[i]);
//     }
//     duplicado = false;
//   }

//   return listaFinal;
// }

List<int> removerDuplicatas(List<int> numeros) {
  List<int> listaFinal = [];

  for(int i=0;i<numeros.length;i++){
    if(!listaFinal.contains(numeros[i]))
    listaFinal.add(numeros[i]);
  }
  return listaFinal;
}


// int tamanhoTexto(String? texto) {
//   // Complete aqui
//   if(texto == null){
//     return -1;
//   }
//   return texto.length;
// }

int tamanhoTexto(String? texto){
  return texto?.length ??-1;
}
 
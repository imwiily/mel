# MEL · Checklist de testes do Vector 2D

## 01 · Construtor · Vector.new

Comece por N02. Passe os argumentos exatamente como aparecem, inclusive quando o primeiro for `nil`. Se usar uma tabela de casos, guarde `x` e `y` em campos separados para evitar depender do comprimento de uma lista com lacunas.

- [x] **N01** · `V(10, 20)` → `(10, 20)` — A suíte já verifica os dois campos e a metatable. Os valores diferentes revelam uma troca de eixos.
- [x] **N02** · `V()` → `(0, 0)` — Omitir os dois argumentos.
- [x] **N03** · `V(10)` → `(10, 0)` — Omitir apenas o segundo.
- [x] **N04** · `V(nil, 20)` → `(0, 20)` — Preservar o segundo argumento quando falta o primeiro.
- [x] **N05** · `V(10, nil)` → `(10, 0)` — Passar nil explicitamente no segundo campo.
- [x] **N06** · `V(nil, nil)` → `(0, 0)` — Aplicar os dois valores padrão.
- [x] **N07** · `V(-10, -20)` → `(-10, -20)` — Preservar os sinais.
- [x] **N08** · `V(1.5, 2.5)` → `(1.5, 2.5)` — Preservar as casas decimais.
- [x] **N09** · `V(0, -7)` → `(0, -7)` — Aceitar um zero explícito.
- [x] **N10** · `a = V(2, 3), b = V(2, 3)` → `Instâncias distintas` — Altere a.x para 99. b deve continuar em (2, 3).

## 02 · Cópia · clone

A atribuição `b = a` cria outro nome para a mesma tabela. O clone precisa ser uma segunda tabela. Nos casos de alteração, crie um par novo em cada teste.

- [x] **C01** · `V(3, -4):clone()` → `(3, -4)` — Copiar os valores na ordem correta.
- [x] **C02** · `V():clone()` → `(0, 0)` — Clonar a origem.
- [x] **C03** · `V(-1.5, 2.25):clone()` → `(-1.5, 2.25)` — Preservar precisão e sinal.
- [x] **C04** · `a = V(3, 4), b = a:clone()` → `rawequal(a, b) == false` — Detectar um clone que devolve self.
- [x] **C05** · `b.x = 99 após clonar a = V(3, 4)` → `a = (3, 4), b = (99, 4)` — Mudar a cópia sem alterar a origem.
- [x] **C06** · `a.y = -8 após clonar a = V(3, 4)` → `a = (3, -8), b = (3, 4)` — Mudar a origem sem alterar a cópia.

## 03 · Desempacotamento · unpack

Confira os dois retornos separadamente. Para detectar um terceiro retorno acidental, inclusive `nil`, conte os resultados com `select("#", ...)`.

- [x] **U01** · `V(10, 20):unpack()` → `10, 20 · dois números` — Detectar a troca de x e y.
- [x] **U02** · `V(0, 0):unpack()` → `0, 0 · dois números` — Devolver os dois zeros.
- [x] **U03** · `V(-3, 0):unpack()` → `-3, 0 · dois números` — Preservar o sinal e o zero final.
- [x] **U04** · `V(0, 2.5):unpack()` → `0, 2.5 · dois números` — Preservar o zero inicial e a fração.
- [x] **U05** · `V(V(-2, 7):unpack())` → `(-2, 7)` — Reconstruir o vetor usando os dois retornos.

## 04 · Comprimento · length

Os oito primeiros casos já estão em `vector_test_length.lua`. Mantenha-os e acrescente só os cenários novos.

- [x] **L01** · `V(6, 8):length()` → `10` — Comprimento exato.
- [x] **L02** · `V(0, 0):length()` → `0` — Origem.
- [x] **L03** · `V(5, 0):length()` → `5` — Eixo X positivo.
- [x] **L04** · `V(0, 5):length()` → `5` — Eixo Y positivo.
- [x] **L05** · `V(-6, 8):length()` → `10` — X negativo.
- [x] **L06** · `V(6, -8):length()` → `10` — Y negativo.
- [x] **L07** · `V(0, -5):length()` → `5` — Eixo Y negativo.
- [x] **L08** · `V(-5, 0):length()` → `5` — Eixo X negativo.
- [x] **L09** · `V(-3, -4):length()` → `5` — Dois sinais negativos.
- [x] **L10** · `V(0.3, 0.4):length()` → `≈ 0.5` — Componentes fracionários.
- [x] **L11** · `V(1, 1):length()` → `≈ 1.41421356237` — Resultado irracional.

## 05 · Comprimento ao quadrado · lengthSquared

O método já é chamado por `length()`. Testá-lo diretamente ajuda a descobrir qual função quebrou. Use valores calculados à mão.

- [x] **Q01** · `V(3, 4):lengthSquared()` → `25` — Distinguir 25 de 5.
- [x] **Q02** · `V(0, 0):lengthSquared()` → `0` — Origem.
- [x] **Q03** · `V(-3, -4):lengthSquared()` → `25` — Os sinais desaparecem ao elevar ao quadrado.
- [x] **Q04** · `V(0, -7):lengthSquared()` → `49` — Apenas Y contribui.
- [x] **Q05** · `V(-2, 0):lengthSquared()` → `4` — Apenas X contribui.
- [x] **Q06** · `V(0.5, 1.5):lengthSquared()` → `2.5` — Somar 0.25 e 2.25.

## 06 · Distância · distance

Use dois pontos fora da origem. Se o teste sempre começar em (0, 0), uma implementação que só calcula o comprimento do segundo vetor pode passar.

- [x] **D01** · `V(1, 2):distance(V(4, 6))` → `5` — Deslocamento de (3, 4).
- [x] **D02** · `V(4, 6):distance(V(1, 2))` → `5` — Inverter a ordem mantém a distância.
- [x] **D03** · `V(2, 3):distance(V(2, 3))` → `0` — Duas instâncias na mesma posição.
- [x] **D04** · `V(-3, 2):distance(V(4, 2))` → `7` — Separação horizontal.
- [x] **D05** · `V(2, -3):distance(V(2, 5))` → `8` — Separação vertical.
- [x] **D06** · `V(-2, -3):distance(V(1, 1))` → `5` — Passar de coordenadas negativas a positivas.
- [x] **D07** · `V(0, 0):distance(V(-6, 8))` → `10` — Distância até a origem.
- [x] **D08** · `V(0.5, 0.5):distance(V(1.5, 1.5))` → `≈ 1.41421356237` — Coordenadas fracionárias.
- [x] **D09** · `a:distance(a), com a = V(7, -2)` → `0` — Mesmo objeto em ambos os lados.

## 07 · Soma · __add

Escolha pares de componentes bem diferentes para revelar trocas de eixo. A01 já compara os valores. Confira também as garantias dos casos P01 a P10.

- [x] **A01** · `V(1, 2) + V(10, 20)` → `(11, 22)` — Somar por componente.
- [x] **A02** · `V(10, 20) + V(1, 2)` → `(11, 22)` — Inverter os operandos.
- [x] **A03** · `V(-3, 7) + V(5, -2)` → `(2, 5)` — Combinar sinais.
- [x] **A04** · `V(3, -4) + V(-3, 4)` → `(0, 0)` — Cancelar componentes opostos.
- [x] **A05** · `V(4, -2) + V()` → `(4, -2)` — Somar o vetor zero.
- [x] **A06** · `V(1.25, -0.5) + V(0.5, 2)` → `(1.75, 1.5)` — Somar frações.

## 08 · Subtração · __sub

Preste atenção à ordem. Inverter os operandos inverte o sinal do resultado.

- [x] **S01** · `V(5, 6) - V(2, 1)` → `(3, 5)` — Subtrair por componente.
- [x] **S02** · `V(2, 1) - V(5, 6)` → `(-3, -5)` — Inverter os operandos.
- [x] **S03** · `V(3, -4) - V(3, -4)` → `(0, 0)` — Subtrair valores iguais.
- [x] **S04** · `V(3, -4) - V()` → `(3, -4)` — Zero à direita.
- [x] **S05** · `V() - V(3, -4)` → `(-3, 4)` — Zero à esquerda.
- [x] **S06** · `V(-1.5, 3) - V(-2, 0.5)` → `(0.5, 2.5)` — Subtrair um componente negativo e uma fração.

## 09 · Negação · __unm

O operador unário recebe um único vetor. Use parênteses na dupla negação porque dois hífens seguidos iniciam um comentário em Lua.

- [x] **G01** · `-V(3, 4)` → `(-3, -4)` — Inverter os dois sinais.
- [x] **G02** · `-V(-2, 7)` → `(2, -7)` — Tratar sinais mistos.
- [x] **G03** · `-V()` → `(0, 0)` — Negar o vetor zero.
- [x] **G04** · `-V(0, -0.5)` → `(0, 0.5)` — Preservar o eixo nulo.
- [x] **G05** · `-(-V(2, -5))` → `(2, -5)` — Recuperar os valores originais.

## 10 · Multiplicação · __mul

M01 e M02 compartilham uma chamada do Runner. Separá-los facilita saber qual ordem falhou.

- [x] **M01** · `V(4, 5) * 3` → `(12, 15)` — Escalar à direita.
- [x] **M02** · `3 * V(4, 5)` → `(12, 15)` — Escalar à esquerda.
- [x] **M03** · `V(-2, 4) * 0` → `(0, 0)` — Zerar os componentes.
- [x] **M04** · `0 * V(3, -6)` → `(0, 0)` — Zero à esquerda.
- [x] **M05** · `V(-3, 7) * 1` → `(-3, 7)` — Preservar os valores.
- [x] **M06** · `V(3, -4) * -2` → `(-6, 8)` — Inverter sinais e aplicar escala.
- [x] **M07** · `0.5 * V(-3, 5)` → `(-1.5, 2.5)` — Escalar fracionário à esquerda.
- [x] **M08** · `V() * 10` → `(0, 0)` — Escalar o vetor zero.

## 11 · Erros de multiplicação

Para cada erro, verifique se a operação falhou e se a mensagem contém o trecho indicado. Em X06, a string está à esquerda e o primeiro argumento falha na validação de vetor.

- [x] **X01** · `V(1, 2) * "2"` → Erro com `not a number` — Rejeitar texto mesmo quando parece um número.
- [x] **X02** · `V(1, 2) * true` → Erro com `not a number` — Rejeitar booleano.
- [x] **X03** · `V(1, 2) * nil` → Erro com `not a number` — Rejeitar valor ausente.
- [x] **X04** · `V(1, 2) * {}` → Erro com `not a number` — Rejeitar tabela comum.
- [x] **X05** · `V(1, 2) * V(3, 4)` → Erro com `not a number` — Rejeitar um segundo vetor como escalar.
- [x] **X06** · `"abc" * V(1, 2)` → Erro com `not a vector` — Verificar o caminho de erro com operando inválido à esquerda.

## 12 · Divisão válida · __div

B01 a B03 estão agrupados na suíte. A ordem importa. Em B04, zero é o numerador. Em B03, só o componente X do numerador vale zero.

- [x] **B01** · `V(10, 20) / 2` → `(5, 10)` — Divisão direta.
- [x] **B02** · `2 / V(10, 20)` → `(0.2, 0.1)` — Divisão inversa componente a componente.
- [x] **B03** · `V(0, 20) / 10` → `(0, 2)` — X nulo no numerador.
- [x] **B04** · `0 / V(10, 20)` → `(0, 0)` — Aceitar escalar zero no numerador.
- [x] **B05** · `V(10, 0) / 2` → `(5, 0)` — Y nulo no numerador.
- [x] **B06** · `V() / 3` → `(0, 0)` — Ambos os componentes do numerador nulos.
- [x] **B07** · `V(10, -20) / -2` → `(-5, 10)` — Divisor negativo.
- [x] **B08** · `V(3, -5) / 0.5` → `(6, -10)` — Divisor fracionário.
- [x] **B09** · `V(3, -5) / 1` → `(3, -5)` — Divisor unitário.
- [x] **B10** · `12 / V(-3, 4)` → `(-4, 3)` — Componente negativo no denominador.
- [x] **B11** · `-6 / V(2, -3)` → `(-3, 2)` — Escalar negativo à esquerda.
- [x] **B12** · `V(1, 2) / 3` → `≈ (0.33333333333, 0.66666666667)` — Dízimas nos dois componentes.

## 13 · Erros de divisão

O caso E03 usa uma tabela comum. E08 usa outra instância de Vector. Mesmo tendo o mesmo tipo básico em Lua, são entradas diferentes para o MEL.

- [x] **E01** · `V(10, 20) / "text"` → Erro com `Invalid argument` — Texto.
- [x] **E02** · `V(10, 20) / true` → Erro com `Invalid argument` — Booleano.
- [x] **E03** · `V(10, 20) / {}` → Erro com `Invalid argument` — Tabela comum.
- [x] **E04** · `V(10, 20) / 0` → Erro com `Can't divide a number by 0` — Escalar zero no denominador.
- [x] **E05** · `10 / V(0, 20)` → Erro com `Can't divide a scalar by vector zero` — X nulo no denominador.
- [x] **E06** · `10 / V(10, 0)` → Erro com `Can't divide a scalar by vector zero` — Y nulo no denominador.
- [x] **E07** · `V(10, 20) / nil` → Erro com `Invalid argument` — Ausência de divisor.
- [x] **E08** · `V(10, 20) / V(2, 4)` → Erro com `Invalid argument` — Outro vetor como divisor.
- [x] **E09** · `10 / V()` → Erro com `Can't divide a scalar by vector zero` — Os dois componentes são zero.
- [x] **E10** · `0 / V(0, 5)` → Erro com `Can't divide a scalar by vector zero` — Numerador zero não elimina a divisão por zero em X.
- [x] **E11** · `V() / 0` → Erro com `Can't divide a number by 0` — Vetor zero dividido por zero.
- [x] **E12** · `V(10, 20) / "2"` → Erro com `Invalid argument` — Texto com aparência de número.
- [x] **E13** · `"abc" / V(10, 20)` → Erro com `not a vector` — Operando inválido à esquerda.

## 14 · Identidade, metatable e preservação dos operandos

Em cada caso, recrie `a = V(6, -8)` e `b = V(2, 4)`. Confira os valores indicados, a metatable do resultado e os campos originais após a operação. O resultado deve ser uma instância diferente de cada vetor usado. Compare referências com `rawequal` para o teste continuar válido quando existir `__eq`.

- [x] **P01** · `a + b` → `(8, -4)` — Preservar os dois vetores.
- [x] **P02** · `a - b` → `(4, -12)` — Preservar os dois vetores.
- [x] **P03** · `-a` → `(-6, 8)` — Negar sem alterar a.
- [x] **P04** · `a * 1` → `(6, -8)` — Mesmo com valores iguais, devolver outra instância.
- [x] **P05** · `2 * a` → `(12, -16)` — Escalar à esquerda.
- [x] **P06** · `a / 1` → `(6, -8)` — Divisão por um também cria outra instância.
- [x] **P07** · `24 / a` → `(4, -3)` — Preservar o denominador.
- [x] **P08** · `a + a` → `(12, -16)` — Usar a mesma referência nos dois lados.
- [x] **P09** · `a:distance(b)` → `≈ 12.64911064067` — Após a leitura, ambos devem manter suas coordenadas.
- [x] **P10** · `a / 0` → `Erro e a = (6, -8)` — Após capturar o erro, verificar a novamente.

## 15 · Integração com o MEL

Use a entrada pública `require("mel")` para verificar que quem usa a biblioteca consegue acessar exatamente o módulo testado.

- [x] **I01** · `require("mel").Vector` → `Mesmo módulo de mel.math.vector` — Comparar a referência pública com a importação direta.
- [x] **I02** · `require("mel").Vector.new(3, 4):length()` → `5` — Chamar um método pelo módulo público.
- [x] **I03** · `(V(1, 2) + V(2, 2)):length()` → `5` — Encadear um método após uma soma.
- [x] **I04** · `(V(2, 3) + V(1, 1)) * 2 - V(1, 2)` → `(5, 6)` — Combinar operadores sem perder a metatable.

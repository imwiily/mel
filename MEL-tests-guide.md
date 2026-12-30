# MEL · Checklist de testes do Vector 2D

**Aula 08** · Lua e LÖVE · Versão 0.1.0-dev · 29 de dezembro de 2026
[Implementação de Vector](https://github.com/imwiily/mel/blob/cfa4e4b9fd6832272f0f356cf68d2bb3c8b548cb/mel/math/vector.lua) · [Suíte revisada](https://github.com/imwiily/mel/tree/cfa4e4b9fd6832272f0f356cf68d2bb3c8b548cb/tests) · [Runner](https://github.com/imwiily/mel/blob/cfa4e4b9fd6832272f0f356cf68d2bb3c8b548cb/tests/runner.lua)

**117 cenários** · 23 já verificados pela suíte · 94 a acrescentar · 6 decisões de API à parte

**Comece por N02.** Crie um vetor sem argumentos. Confira se ele tem a metatable de Vector e se cada coordenada vale zero. Troque uma expectativa de propósito, rode a suíte e confira se o erro identifica o eixo correto. Restaure o valor antes de marcar a caixa.

## Como usar

- `V(x, y)` abrevia `Vector.new(x, y)`. O exemplo `(3, 4)` após a seta representa um vetor com `x = 3` e `y = 4`. Em `unpack()`, espere dois retornos separados.
- **[x]** indica uma expectativa já verificada diretamente no commit revisado. **[ ]** indica um teste a escrever. Marque as caixas conforme avançar. Os 20 testes do Runner incluem 23 cenários desta lista porque uma chamada pode reunir várias operações.
- Em cada teste, prepare os dados, execute a operação e compare o resultado com valores definidos de antemão. Use o identificador do caso no nome exibido pelo Runner. Inclua o esperado e o recebido na mensagem de falha.
- Para vetores, confira X e Y individualmente. Os casos P01 a P10 testam também se o resultado é um novo Vector e se os operandos permanecem intactos. Para comparar a identidade das tabelas, use `rawequal`.
- **≈** indica aproximação. Para os números deste roteiro, aceite uma diferença absoluta de até `0.000001`. Em vetores, aplique a tolerância a cada coordenada.
- Para erros esperados, coloque só a operação sob teste dentro de `pcall`. Confira se ela falhou e se a mensagem contém o trecho indicado, ignorando caminho e número da linha. Uma falha por outro motivo deve reprovar o teste.

## Progresso por assunto

| Casos | Assunto | Já cobertos | A escrever |
|---|---|---:|---:|
| N01–N10 | Construtor · Vector.new | 1 | 9 |
| C01–C06 | Cópia · clone | 0 | 6 |
| U01–U05 | Desempacotamento · unpack | 0 | 5 |
| L01–L11 | Comprimento · length | 8 | 3 |
| Q01–Q06 | Comprimento ao quadrado · lengthSquared | 0 | 6 |
| D01–D09 | Distância · distance | 0 | 9 |
| A01–A06 | Soma · __add | 1 | 5 |
| S01–S06 | Subtração · __sub | 1 | 5 |
| G01–G05 | Negação · __unm | 0 | 5 |
| M01–M08 | Multiplicação · __mul | 2 | 6 |
| X01–X06 | Erros de multiplicação | 0 | 6 |
| B01–B12 | Divisão válida · __div | 3 | 9 |
| E01–E13 | Erros de divisão | 7 | 6 |
| P01–P10 | Identidade, metatable e preservação dos operandos | 0 | 10 |
| I01–I04 | Integração com o MEL | 0 | 4 |
| **Total** | **Vector 2D** | **23** | **94** |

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

- [ ] **X01** · `V(1, 2) * "2"` → Erro com `not a number` — Rejeitar texto mesmo quando parece um número.
- [ ] **X02** · `V(1, 2) * true` → Erro com `not a number` — Rejeitar booleano.
- [ ] **X03** · `V(1, 2) * nil` → Erro com `not a number` — Rejeitar valor ausente.
- [ ] **X04** · `V(1, 2) * {}` → Erro com `not a number` — Rejeitar tabela comum.
- [ ] **X05** · `V(1, 2) * V(3, 4)` → Erro com `not a number` — Rejeitar um segundo vetor como escalar.
- [ ] **X06** · `"abc" * V(1, 2)` → Erro com `not a vector` — Verificar o caminho de erro com operando inválido à esquerda.

## 12 · Divisão válida · __div

B01 a B03 estão agrupados na suíte. A ordem importa. Em B04, zero é o numerador. Em B03, só o componente X do numerador vale zero.

- [x] **B01** · `V(10, 20) / 2` → `(5, 10)` — Divisão direta.
- [x] **B02** · `2 / V(10, 20)` → `(0.2, 0.1)` — Divisão inversa componente a componente.
- [x] **B03** · `V(0, 20) / 10` → `(0, 2)` — X nulo no numerador.
- [ ] **B04** · `0 / V(10, 20)` → `(0, 0)` — Aceitar escalar zero no numerador.
- [ ] **B05** · `V(10, 0) / 2` → `(5, 0)` — Y nulo no numerador.
- [ ] **B06** · `V() / 3` → `(0, 0)` — Ambos os componentes do numerador nulos.
- [ ] **B07** · `V(10, -20) / -2` → `(-5, 10)` — Divisor negativo.
- [ ] **B08** · `V(3, -5) / 0.5` → `(6, -10)` — Divisor fracionário.
- [ ] **B09** · `V(3, -5) / 1` → `(3, -5)` — Divisor unitário.
- [ ] **B10** · `12 / V(-3, 4)` → `(-4, 3)` — Componente negativo no denominador.
- [ ] **B11** · `-6 / V(2, -3)` → `(-3, 2)` — Escalar negativo à esquerda.
- [ ] **B12** · `V(1, 2) / 3` → `≈ (0.33333333333, 0.66666666667)` — Dízimas nos dois componentes.

## 13 · Erros de divisão

O caso E03 usa uma tabela comum. E08 usa outra instância de Vector. Mesmo tendo o mesmo tipo básico em Lua, são entradas diferentes para o MEL.

- [x] **E01** · `V(10, 20) / "text"` → Erro com `Invalid argument` — Texto.
- [x] **E02** · `V(10, 20) / true` → Erro com `Invalid argument` — Booleano.
- [x] **E03** · `V(10, 20) / {}` → Erro com `Invalid argument` — Tabela comum.
- [x] **E04** · `V(10, 20) / 0` → Erro com `Can't divide a number by 0` — Escalar zero no denominador.
- [x] **E05** · `10 / V(0, 20)` → Erro com `Can't divide a scalar by vector zero` — X nulo no denominador.
- [x] **E06** · `10 / V(10, 0)` → Erro com `Can't divide a scalar by vector zero` — Y nulo no denominador.
- [x] **E07** · `V(10, 20) / nil` → Erro com `Invalid argument` — Ausência de divisor.
- [ ] **E08** · `V(10, 20) / V(2, 4)` → Erro com `Invalid argument` — Outro vetor como divisor.
- [ ] **E09** · `10 / V()` → Erro com `Can't divide a scalar by vector zero` — Os dois componentes são zero.
- [ ] **E10** · `0 / V(0, 5)` → Erro com `Can't divide a scalar by vector zero` — Numerador zero não elimina a divisão por zero em X.
- [ ] **E11** · `V() / 0` → Erro com `Can't divide a number by 0` — Vetor zero dividido por zero.
- [ ] **E12** · `V(10, 20) / "2"` → Erro com `Invalid argument` — Texto com aparência de número.
- [ ] **E13** · `"abc" / V(10, 20)` → Erro com `not a vector` — Operando inválido à esquerda.

## 14 · Identidade, metatable e preservação dos operandos

Em cada caso, recrie `a = V(6, -8)` e `b = V(2, 4)`. Confira os valores indicados, a metatable do resultado e os campos originais após a operação. O resultado deve ser uma instância diferente de cada vetor usado. Compare referências com `rawequal` para o teste continuar válido quando existir `__eq`.

- [ ] **P01** · `a + b` → `(8, -4)` — Preservar os dois vetores.
- [ ] **P02** · `a - b` → `(4, -12)` — Preservar os dois vetores.
- [ ] **P03** · `-a` → `(-6, 8)` — Negar sem alterar a.
- [ ] **P04** · `a * 1` → `(6, -8)` — Mesmo com valores iguais, devolver outra instância.
- [ ] **P05** · `2 * a` → `(12, -16)` — Escalar à esquerda.
- [ ] **P06** · `a / 1` → `(6, -8)` — Divisão por um também cria outra instância.
- [ ] **P07** · `24 / a` → `(4, -3)` — Preservar o denominador.
- [ ] **P08** · `a + a` → `(12, -16)` — Usar a mesma referência nos dois lados.
- [ ] **P09** · `a:distance(b)` → `≈ 12.64911064067` — Após a leitura, ambos devem manter suas coordenadas.
- [ ] **P10** · `a / 0` → `Erro e a = (6, -8)` — Após capturar o erro, verificar a novamente.

## 15 · Integração com o MEL

Use a entrada pública `require("mel")` para verificar que quem usa a biblioteca consegue acessar exatamente o módulo testado.

- [ ] **I01** · `require("mel").Vector` → `Mesmo módulo de mel.math.vector` — Comparar a referência pública com a importação direta.
- [ ] **I02** · `require("mel").Vector.new(3, 4):length()` → `5` — Chamar um método pelo módulo público.
- [ ] **I03** · `(V(1, 2) + V(2, 2)):length()` → `5` — Encadear um método após uma soma.
- [ ] **I04** · `(V(2, 3) + V(1, 1)) * 2 - V(1, 2)` → `(5, 6)` — Combinar operadores sem perder a metatable.

## Decisões de API antes de criar novos testes

Estes pontos ficam fora da contagem. Registre a regra escolhida antes de transformar cada entrada em teste. Exigir validação estrita mudaria o comportamento atual do MEL.

| Entrada para investigar | Comportamento atual | Decisão ou recomendação |
|---|---|---|
| `V("banana", true)` | O construtor guarda ambos os valores. | Aceitar somente números e nil. Testar texto, booleano e tabela em cada posição separadamente. |
| `V(1, 2) + {x = 3, y = 4}` | A soma aceita a tabela e devolve (4, 6). | Decidir se a soma aceita qualquer tabela com x e y numéricos ou exige Vector. Testar os dois lados. |
| `V(1, 2) - {x = 3, y = 4}` | A subtração aceita a tabela e devolve (-2, -2). | Aplicar a mesma regra da soma e testar as duas ordens. |
| `V(1, 2):distance({x = 4, y = 6})` | A distância calculada é 5. | Decidir se um ponto com x e y é suficiente ou se precisa ser Vector. |
| `V(1, 2) + 2, V(1, 2) - nil, V(1, 2):distance({})` | Lua gera erros internos ao acessar campos ou calcular. | Escolher se o MEL deve emitir mensagens próprias. Testar cada operação separadamente. |
| `V(0/0, math.huge)` | O construtor permite NaN e infinito. | Definir se o módulo aceita números não finitos. Se aceitar NaN, lembrar que ele é diferente de si mesmo. |

## Como encerrar a revisão

1. Execute a suíte pelo `main.lua`. No Mac, abra o terminal na raiz do MEL e execute `/Applications/love.app/Contents/MacOS/love .`.
2. Confira se cada grupo foi realmente chamado por `VectorTest.test()`. O Runner atual acumula contadores na mesma sessão. Reinicie o processo para obter uma contagem limpa.
3. Em uma cópia temporária, faça `clone()` devolver o próprio vetor. C04 deve falhar. Restaure a função, rode novamente e confirme que tudo voltou a passar.
4. Revise as caixas pendentes e anote as decisões da API. O total que aparece no Runner depende de como você agrupar os cenários.

**Escopo** · Este roteiro cobre a API de Vector disponível no commit [cfa4e4b](https://github.com/imwiily/mel/commit/cfa4e4b9fd6832272f0f356cf68d2bb3c8b548cb). Igualdade por valor, representação textual e normalização ficam para quando esses recursos forem implementados.

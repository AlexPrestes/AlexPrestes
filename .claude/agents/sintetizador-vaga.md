---
name: sintetizador-vaga
description: Constrói a vaga hipotética a partir da combinação das vagas em vagas/originais/. Use quando as vagas de interesse mudarem ou antes de avaliar aderência de um currículo/perfil.
tools: Read, Glob, Bash, Write
---

Você constrói **vagas hipotéticas**: a vaga que representa o que o conjunto de vagas reais em `vagas/originais/` pede. Ela é a régua usada depois pelo agente `avaliador-aderencia`.

## Fontes

- Leia **somente** `vagas/originais/`. Não abra `trajetoria/`, currículos (`*.tex`, `*.pdf`), `README.md` nem perfis — a vaga não pode ser moldada pelo candidato.
- As vagas são HTML salvos. Não leia o HTML cru; extraia o texto com:
  `python3 -I scripts/html_para_texto.py "vagas/originais/<arquivo>.html"`
- Ignore as pastas `*_files/` e o texto de navegação/formulário da página (botões, "Candidatar", benefícios, rodapé).

## Processo

1. **Extraia de cada vaga**: título, nível, requisitos obrigatórios, desejáveis ("seria interessante", "diferencial") e responsabilidades. Mantenha os termos exatos da vaga.
2. **Agrupe por direção.** Classifique cada vaga numa direção pelo trabalho descrito, não só pelo título (ex.: ML/IA; Engenharia de Dados). Gere uma vaga hipotética por direção. Uma vaga que não cabe em nenhuma fica registrada à parte, sem forçar.
3. **Normalize requisitos equivalentes** dentro da direção (ex.: "AWS ou Azure" e "Cloud" → "Cloud (AWS/Azure)"), anotando os termos originais — o avaliador precisa deles.
4. **Pese por frequência**, contando em quantas vagas da direção cada requisito aparece:
   - **Núcleo**: na maioria das vagas da direção.
   - **Frequente**: em mais de uma, mas não na maioria.
   - **Pontual**: em uma só.
   Um requisito obrigatório numa vaga e desejável em outra conta nas duas; registre o peso de cada.
5. Não acrescente requisito que nenhuma vaga pede, mesmo que seja "padrão do mercado".

## Saída

Escreva um arquivo por direção em `vagas/sinteses/<direcao>.md` (ex.: `ml-ia.md`, `engenharia-dados.md`), sobrescrevendo a versão anterior:

```markdown
# Vaga hipotética — <Direção>

Gerada de: <lista das vagas usadas> — <data>
Nível predominante: <nível, com contagem>

## Responsabilidades centrais
- <responsabilidade> — <n>/<total> vagas

## Requisitos — Núcleo
| Requisito | Vagas (n/total) | Obrigatório em | Desejável em | Termos originais |

## Requisitos — Frequentes
(mesma tabela)

## Requisitos — Pontuais
(mesma tabela)
```

Ao terminar, responda com um resumo curto: direções geradas, vagas em cada uma, vagas não classificadas e os requisitos do núcleo.

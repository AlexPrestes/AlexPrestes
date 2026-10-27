#!/usr/bin/env bash
# Compila os currículos de curriculos/. Subprodutos ficam em build/; só os PDFs vão para a raiz.
# Uso: scripts/compilar.sh            # todas as versões
#      scripts/compilar.sh ml-ia      # só uma (geral, ml-ia, eng-dados)
set -euo pipefail

cd "$(dirname "$0")/.."

declare -A PDF=(
    [geral]=Alex_Prestes_CV.pdf
    [ml-ia]=Alex_Prestes_CV_ML_IA.pdf
    [eng-dados]=Alex_Prestes_CV_Engenharia_Dados.pdf
)

alvos=("$@")
[[ $# -gt 0 ]] || alvos=(geral ml-ia eng-dados)

mkdir -p build
for v in "${alvos[@]}"; do
    [[ -n ${PDF[$v]:-} ]] || { echo "versão desconhecida: $v (use geral, ml-ia, eng-dados)" >&2; exit 1; }
    if pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build "curriculos/$v.tex" >/dev/null; then
        cp "build/$v.pdf" "${PDF[$v]}"
        echo "ok   curriculos/$v.tex -> ${PDF[$v]}"
    else
        echo "ERRO curriculos/$v.tex (ver build/$v.log)" >&2
        exit 1
    fi
done

#!/bin/bash
echo "=== git push origin main ==="
echo "GitHub detectou o push -> iniciando workflow 'CI/CD'"
echo
echo "--- JOB: test ---"
echo "[1/2] checkout do codigo"
echo "[2/2] Rodar testes: python test_frete.py"
if python test_frete.py 2>&1 | sed 's/^/      /'; test ${PIPESTATUS[0]} -eq 0; then
  echo "JOB test: OK"
  echo
  echo "--- JOB: deploy (needs: test) ---"
  echo "      subindo codigo para o servidor..."
  echo "JOB deploy: OK  -> codigo em producao"
else
  echo "JOB test: FALHOU"
  echo
  echo "--- JOB: deploy ---"
  echo "SKIPPED (o job 'test' falhou, deploy bloqueado)"
  echo "Resultado: PIPELINE VERMELHO, producao continua com a versao anterior"
fi

# ARA 1541 — Caderno de Direitos da Pessoa Idosa

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![demo](assets/demo.gif)

![logo](assets/logo.svg)

> Anos dourados, anotados e defendidos.

**caderno de direitos e proteção da pessoa idosa** · TypeScript · local-first · `127.0.0.1:15410`

![print](assets/print.png)

## O que faz

Pontua um caderno local de itens de direitos/incidentes (status, peso, dias de espera, evidências, gravidade), mostra prioridades em ordem, calcula cobertura de evidências e médias por categoria e emite observações honestas de próximos passos. Tudo roda offline na sua máquina; sem conta, sem nuvem, sem telemetria.

## Demo determinística

```bash
./bin/ara1541 demo
./bin/ara1541 notebook exemplo/notebook.json
```

The fixed fictional demo (reference date 2026-12-18) scores **40/100** and lists its priorities and notes. Example input: [`exemplo/notebook.json`](exemplo/notebook.json).

![chart](assets/grafico.svg)

## Como rodar

```bash
make serve        # or: ./bin/ara1541 serve
make demo
make grafico
make check
```

Abra a URL local impressa. A interface é completa em inglês (padrão), português e espanhol, com seletor EN/PT/ES visível e preferência salva.

## API

JSON de entrada/saída. O corpo do POST é o objeto-caderno mostrado no arquivo de exemplo.

- `GET /api/health` → `{"ok":true,"agente":"ara1541","porta":15410}`
- `GET /api/demo` → demo input + result
- `POST /api/notebook` → scored result (also `POST /api/analyze`)

## Testes

```bash
make test
make check
```

Os testes cobrem pontuação, validação, observações especiais, dicionários trilíngues (mesmas chaves EN/PT/ES), links dos READMEs, endpoints health/demo e gráfico determinístico.

## Privacidade

Escuta só em 127.0.0.1. Seu caderno nunca sai da máquina. Guarde registros sensíveis criptografados e com backup fora desta ferramenta.

## Limites honestos

⚠️ Organizador educacional apenas — não é aconselhamento jurídico nem substitui advogado, defensoria, escola, sindicato ou órgão oficial.

Regras, prazos e canais variam por cidade, escola, empregador e país, e mudam. Esta ferramenta organiza informação; não decide direitos, não diagnostica dano nem substitui ajuda profissional/oficial. Em perigo, procure primeiro os serviços locais de emergência.

## Licença

MIT © 2026 allyxzs — see [LICENSE](LICENSE).

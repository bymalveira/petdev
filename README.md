# PetDev

> Sistema de gestão para pet shops e banho e tosa, com agenda sem conflito de horário e múltiplos perfis de acesso.

**Demo:** [link em breve] · **Status:** em desenvolvimento

![Demonstração do PetDev](docs/img/demo.gif)

## Demo

| Perfil              | E-mail      | Senha       |
| ------------------- | ----------- | ----------- |
| Admin da plataforma | _a definir_ | _a definir_ |
| Dono de pet shop    | _a definir_ | _a definir_ |
| Atendente           | _a definir_ | _a definir_ |

## O problema

Pet shops pequenos controlam agenda, fichas de animais e vacinas em caderno ou WhatsApp.
O PetDev centraliza agendamento, histórico dos pets, lembretes e caixa do dia.

## Funcionalidades

**MVP**

- [ ] Cadastro de tutores e pets
- [ ] Catálogo de serviços com preço por porte
- [ ] Agenda por profissional com duração variável e bloqueio de conflito
- [ ] Fluxo de atendimento (agendado → em atendimento → pronto → finalizado)
- [ ] Aviso ao tutor via link de WhatsApp
- [ ] Autenticação com perfis e seletor de contexto

**Planejado**

- Carteira de vacinação com alertas, retorno automático, pacotes mensais,
  fotos antes e depois, caixa diário e comissão, agendamento público

## Stack

| Camada         | Tecnologia            | Por quê     |
| -------------- | --------------------- | ----------- |
| App            | Next.js + TypeScript  | _uma frase_ |
| Banco          | PostgreSQL            | _uma frase_ |
| Acesso a dados | _ORM a definir_ + SQL | _uma frase_ |
| Hospedagem     | Vercel + Neon         | _uma frase_ |

## Decisões técnicas

- **Conflito de horário garantido no banco** — _resumo + link para docs/_
- **Perfis por vínculo e contexto ativo** — [ADR 0002](docs/decisions/0002-roles-e-contextos.md)
- **Jobs agendados** — _resumo_

## Como rodar

_a preencher quando o projeto subir pela primeira vez_

## Testes

_a preencher_

## Limitações e próximos passos

_a preencher_

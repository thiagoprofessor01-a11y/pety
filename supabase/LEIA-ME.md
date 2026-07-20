# 🗄️ Como conectar o Pety a um banco de dados (guia bem simples)

Hoje o Pety é um app "sem memória": tudo que você faz some quando atualiza a
página. Este guia liga o app a um **banco de dados** (Supabase) para que tudo
fique **salvo de verdade**.

> Pense assim: o banco de dados é um **armário com gavetas**. Cada gaveta é uma
> "tabela" (produtos, pedidos, pets...). Guardar algo lá = fica salvo para sempre.

---

## O que tem nesta pasta

| Arquivo | O que é | Quando usar |
|---|---|---|
| `01-schema.sql` | Cria as gavetas (tabelas) vazias | 1º |
| `02-seed.sql` | Coloca seus dados atuais dentro das gavetas | 2º |
| `03-security.sql` | Tranca as gavetas ("cada um mexe no que é seu") | 3º |
| `gen-seed.mjs` | Robô que recria o `02-seed.sql` a partir do `pety-data.js` | quando mudar os dados |

---

## Passo a passo (10 a 15 minutos)

### 1. Criar a conta e o projeto
1. Entre em **https://supabase.com** e clique em **Start your project** (dá pra entrar com o GitHub).
2. Clique em **New project**.
3. Preencha: **Name** = `pety`; **Database Password** = crie uma senha forte e **guarde num lugar seguro**; **Region** = `South America (São Paulo)`.
4. Clique em **Create new project** e espere ~2 minutos (ele está montando seu armário).

### 2. Criar as gavetas (rodar os SQL)
1. No menu à esquerda, clique em **SQL Editor**.
2. Clique em **+ New query**.
3. Abra o arquivo `01-schema.sql`, **copie tudo**, cole na tela e clique em **Run** (canto inferior direito). Deve aparecer *"Success"*.
4. Repita o mesmo com o `02-seed.sql` (coloca os dados).
5. Repita o mesmo com o `03-security.sql` (tranca as gavetas).

> Se algum der erro dizendo que "já existe", tudo bem — significa que já foi criado antes.

### 3. Pegar as suas "chaves" de acesso
1. Menu à esquerda → **Project Settings** (engrenagem) → **API**.
2. Anote estes dois valores (vamos colar no app):
   - **Project URL** → algo como `https://abcd1234.supabase.co`
   - **anon public** (uma chave longa) → pode ficar no app, é a chave "pública".

> ⚠️ A outra chave, **service_role**, é SECRETA. Nunca coloque no app nem no GitHub.

### 4. Ligar o banco à autenticação (login)
1. Menu → **Authentication** → **Providers** → deixe **Email** ligado.
2. (Opcional, para testar rápido) Em **Authentication → Providers → Email**,
   desligue *"Confirm email"* enquanto testa, para não precisar confirmar e-mail toda hora.

### 5. Conectar no app
É a parte que mexe no código (`index.html`). O resumo do que muda:
- No lugar de ler o `pety-data.js`, o app passa a **ler do banco**.
- Cada ação (favoritar, comprar, agendar, cadastrar pet) passa a **gravar no banco**.

👉 **Me chame de novo dizendo "pode conectar o app"** que eu faço essa parte do
código pra você, deixando um espaço marcado onde você cola a **Project URL** e a
**anon key** do Passo 3.

---

## Perguntas comuns

**Preciso saber programar SQL?** Não. É só copiar, colar e clicar em *Run*.

**Isso custa dinheiro?** O plano gratuito do Supabase basta para começar e testar.

**E quando eu mudar produtos no `pety-data.js`?** Rode `node supabase/gen-seed.mjs`
para gerar o `02-seed.sql` de novo. (Depois que o app estiver salvando no banco,
o `pety-data.js` deixa de ser necessário para o dia a dia.)

**Serve para a App Store?** Sim. O mesmo banco (Supabase) funciona no site e no
futuro app iOS/Android. E o schema já inclui coisas exigidas pela Apple, como
**apagar a conta e todos os dados juntos** (o `on delete cascade`).

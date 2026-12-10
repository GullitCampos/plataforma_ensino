# 🎓 Plataforma de Ensino

Plataforma web de cursos online desenvolvida em **Java (Jakarta EE)** com **Servlets + JSP**, seguindo o padrão **MVC** e persistência em **MySQL** via **JDBC**.: cada pasta `atividade-XX` é uma etapa da evolução, e a pasta `atividade-final` reúne a versão completa da plataforma.

---

## 📑 Sumário

- [Visão geral](#-visão-geral)
- [Funcionalidades](#-funcionalidades)
- [Tecnologias utilizadas](#-tecnologias-utilizadas)
- [Arquitetura](#-arquitetura)
- [Estrutura do repositório](#-estrutura-do-repositório)
- [Modelo de dados](#-modelo-de-dados)
- [Como executar](#-como-executar)
- [Rotas da aplicação](#-rotas-da-aplicação)
- [Evolução do projeto](#-evolução-do-projeto-atividades)
- [Melhorias futuras](#-melhorias-futuras)
- [Autor](#-autor)

---

## 🔎 Visão geral

A plataforma permite navegar por **categorias → cursos → aulas**, além de gerenciar usuários, cursos, categorias e aulas por meio de telas CRUD. Possui **cadastro e login** com senhas protegidas por **BCrypt**, **sessão de usuário**, **upload de foto de perfil** e **upload de notas de aula em PDF**.

## ✨ Funcionalidades

- **Autenticação**
  - Cadastro de usuário (com tratamento de `username` duplicado)
  - Login com verificação de senha via BCrypt e controle de sessão (`HttpSession`)
  - Logout
  - Páginas protegidas: o cabeçalho redireciona para `/login` se não houver sessão
- **Navegação (Home)**: categorias → cursos da categoria → aulas do curso
- **CRUD completo** de:
  - Usuários (inclui troca de senha com confirmação da senha atual)
  - Categorias
  - Cursos
  - Aulas
- **Upload de arquivos**
  - Foto de perfil (`jpg`, `jpeg`, `png`, máx. 5 MB)
  - Notas de aula (`pdf`, máx. 2 MB)
  - Validação de extensão e de tamanho
- **Interface** com CSS próprio (grid de cards, menu superior, dropdown do usuário)

## 🛠 Tecnologias utilizadas

| Camada | Tecnologia | Versão |
|---|---|---|
| Linguagem | Java | 21 |
| Build / dependências | Apache Maven (empacotamento `war`) | — |
| Web | Jakarta Servlet API | 6.1.0 |
| Views | JSP + JSTL (Jakarta) | JSTL API 3.0.2 / Impl. 3.0.1 |
| Servidor de aplicação | Apache Tomcat (compatível com Jakarta EE 10/11) | 10.1+ / 11 |
| Banco de dados | MySQL | 8.x |
| Driver JDBC | MySQL Connector/J | 9.3.0 |
| Criptografia de senha | jBCrypt | 0.4 |
| Upload de arquivos | Apache Commons FileUpload2 (Jakarta Servlet 6) | 2.0.0-M4 |
| Utilitários de I/O | Apache Commons IO | 2.21.0 |
| Front-end | HTML5, CSS3 (variáveis CSS, Grid/Flexbox), JavaScript básico | — |
| Modelagem | MySQL Workbench (`.mwb`) | — |

## 🏗 Arquitetura

O projeto segue o padrão **MVC** com camada de acesso a dados (**DAO**):

```
Navegador ──► Controller (Servlet) ──► DAO ──► MySQL
                    │                    ▲
                    ▼                    │
                  Model  ◄───────────────┘
                    │
                    ▼
               View (JSP + JSTL)
```

- **Model** (`model/`): entidades `User`, `Course`, `Category`, `Lesson` (POJOs).
- **DAO** (`dao/`): consultas com `PreparedStatement` (protege contra SQL Injection); `ConnectionFactory` fornece conexões via `MysqlConnectionPoolDataSource`.
- **Controller** (`controller/`): Servlets anotados com `@WebServlet` que tratam `GET`/`POST`, chamam os DAOs e encaminham (`forward`) para as JSPs. Os controllers de CRUD também demonstram o **ciclo de vida do Servlet** (`init`, `service`, `destroy`).
- **View** (`webapp/WEB-INF/jsp/`): JSPs com JSTL/EL, ficando dentro de `WEB-INF` para não serem acessadas diretamente.
- **Bean** (`bean/`): JavaBeans usados com `<jsp:useBean>` nas páginas `profile.jsp` e `lesson.jsp` (`UserBean`, `LessonBean`, `FileUploadBean`).

## 📁 Estrutura do repositório

```
plataforma_ensino/
├── atividade-00/      # HTML puro: perfil, tabela e portfólio
├── atividade-01/      # HTML: formulário de cadastro e perfil
├── atividade-02/      # Primeiro projeto Maven/WAR (páginas estáticas no Tomcat)
├── atividade-03/      # HTML com imagens/fotos e formulários em WAR
├── atividade-04/      # JDBC + DAO + CRUD em console (Main, CrudXxx) + schema.sql
├── atividade-05/      # Migração para Web: Servlets + JSP + JSTL
├── atividade-07/      # Login/cadastro, sessão e layout (header/footer/CSS)
├── atividade-08/      # JavaBeans e upload de arquivos
├── atividade-x/       # Projeto Maven/WAR base (esqueleto)
└── atividade-final/   # ✅ Versão final da plataforma
    ├── pom.xml
    ├── schema.sql     # Criação do banco (gerado pelo MySQL Workbench)
    ├── initial.sql    # Dados de exemplo
    ├── atividade08.mwb# Modelo ER (Workbench)
    └── src/main/
        ├── java/org/atividade08/
        │   ├── bean/        # FileUploadBean, LessonBean, UserBean
        │   ├── controller/  # Home, Login, Logout, User, Course, Category, Lesson
        │   ├── dao/         # ConnectionFactory, UserDao, CourseDao, CategoryDao, LessonDao
        │   └── model/       # User, Course, Category, Lesson
        └── webapp/
            ├── css/style.css
            ├── content/     # PDFs enviados (notas de aula)
            ├── profile/     # Fotos de perfil (default.png)
            ├── lesson.jsp   # Detalhe da aula + upload de PDF
            ├── profile.jsp  # Perfil + upload de foto
            └── WEB-INF/
                ├── web.xml
                └── jsp/     # login, cadastro, home, user, course, category, lesson, header, footer...
```

## 🗄 Modelo de dados

Banco: `atividade_final` (MySQL, `utf8mb4`).

```
user ──< course >── category
  │         │
  │         └──< lesson
  └──< enrollment >── course
```

| Tabela | Descrição | Principais colunas |
|---|---|---|
| `user` | Usuários da plataforma | `user_id`, `username` (único), `email`, `password_hash` (BCrypt), `name`, `created_time`, `profile_pic` |
| `category` | Categorias de cursos | `category_id` (ex.: `PROG`), `name`, `description` |
| `course` | Cursos | `course_id`, `instructor_id` → `user`, `title`, `description`, `category_id` → `category`, `created_time`, `updated_time` |
| `lesson` | Aulas de um curso | `lesson_id`, `course_id` → `course`, `title`, `content`, `position`, `notes_file` |
| `enrollment` | Matrículas (N:N usuário ↔ curso) | `course_id`, `user_id`, `enrolled_time` |

As chaves estrangeiras usam `ON DELETE CASCADE` / `ON UPDATE CASCADE`.

## 🚀 Como executar

### Pré-requisitos

- **JDK 21**
- **Maven 3.9+**
- **MySQL 8+**
- **Apache Tomcat 10.1+** (Jakarta EE — namespace `jakarta.*`)

### 1. Clonar o repositório

```bash
git clone https://github.com/GullitCampos/plataforma_ensino.git
cd plataforma_ensino/atividade-final
```

### 2. Criar e popular o banco

```bash
mysql -u root -p < schema.sql
mysql -u root -p < initial.sql
```

### 3. Configurar a conexão

Edite `src/main/java/org/atividade08/dao/ConnectionFactory.java` conforme o seu ambiente:

```java
private static final String SERVER_NAME   = "localhost";
private static final String USER          = "root";
private static final String PASSWORD      = "root";
private static final String DATABASE_NAME = "atividade_final";
```

### 4. Gerar o WAR

```bash
mvn clean package
```

O arquivo `target/atividade-final.war` será gerado.

### 5. Implantar no Tomcat

Copie o WAR para a pasta `webapps/` do Tomcat e inicie o servidor (ou faça o deploy pela sua IDE). Acesse:

```
http://localhost:8080/atividade-final/
```

A página inicial (`login`) será exibida.

### 🔑 Usuários de exemplo (`initial.sql`)

| Usuário | Perfil no seed |
|---|---|
| `admin`, `joao`, `maria` | Administrador / instrutores |
| `aluno1`, `aluno2` | Alunos |

> A senha de todos os usuários de exemplo é a que gerou o hash BCrypt presente no `initial.sql`. Se não a souber, basta criar um novo usuário pela tela de **cadastro**.

## 🧭 Rotas da aplicação

| Rota | Método | Descrição |
|---|---|---|
| `/login` | GET / POST | Tela de login e autenticação |
| `/logout` | GET | Encerra a sessão |
| `/home` | GET | Navegação categorias → cursos → aulas (`?category=`, `?course=`) |
| `/user` | GET / POST | CRUD de usuários (cadastro, busca, atualização, remoção) |
| `/category` | GET / POST | CRUD de categorias |
| `/course` | GET / POST | CRUD de cursos |
| `/lesson` | GET / POST | CRUD de aulas (`?course_id=`) |
| `/lesson.jsp?id=` | GET / POST | Detalhe da aula + upload de notas em PDF |
| `/profile.jsp?id=` | GET / POST | Perfil do usuário + upload de foto |

## 📚 Evolução do projeto (atividades)

| Pasta | Conteúdo / conceitos |
|---|---|
| `atividade-00` | Fundamentos de HTML: listas, tabelas, imagens |
| `atividade-01` | Formulários e página de perfil em HTML |
| `atividade-02` | Primeiro projeto Maven (WAR) rodando no Tomcat |
| `atividade-03` | Páginas com imagens e formulários empacotadas em WAR |
| `atividade-04` | Modelagem do banco, JDBC, padrão DAO, CRUD via console |
| `atividade-05` | Servlets, JSP, JSTL e MVC na web |
| `atividade-07` | Login, sessão, cabeçalho/rodapé reutilizáveis e CSS |
| `atividade-08` | JavaBeans, `jsp:useBean` e upload de arquivos |
| `atividade-x` | Esqueleto Maven/WAR de apoio |
| `atividade-final` | Integração de tudo: plataforma completa |

## 🔧 Melhorias futuras

- Mover credenciais do banco para variáveis de ambiente / `DataSource` do Tomcat (JNDI) em vez de código-fonte
- Criar um **filtro de autenticação** (`Filter`) para proteger todas as rotas, inclusive os Servlets de CRUD
- Controle de **papéis** (aluno, instrutor, administrador) e uso efetivo da tabela `enrollment` (matrícula em cursos)
- Escape de saída (`<c:out>`) nas JSPs para prevenir XSS
- Validação mais rigorosa de upload (renomear arquivos, evitar sobrescrita)
- Paginação, busca de cursos e testes automatizados
- Migração futura para um framework (Spring Boot / Jakarta Faces)


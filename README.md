# 💰 Sistema de Conta Bancária – Delphi VCL

Este é um projeto desenvolvido em **Delphi VCL** que simula um **sistema simples de conta bancária**, permitindo **criar uma conta**, realizar **depósitos**, **saques** e **exibir o saldo**.  
O sistema foi desenvolvido aplicando conceitos de **Programação Orientada a Objetos (POO)**, com classes separadas para regras de negócio e validações.

---

## 🏦 Funcionalidades

* Criar uma conta informando:
  - **Número da conta**
  - **Nome do titular**
* Depositar valores (somente números maiores que zero).
* Sacar valores (somente números maiores que zero e com saldo suficiente).
* Exibir o saldo atual da conta.
* Exibir **log detalhado das operações** (criação, depósito, saque, consultas).

---

## 🖥 Interface do Sistema

O sistema possui uma única tela principal (`TelaPrincipal`) contendo:

### **Componentes Principais**

* `TEdit`  
  - `edtNumeroConta`  
  - `edtNomeTitular`  
  - `edtValorDepositoSaque`

* `TButton`  
  - `btnCriarConta`  
  - `btnDepositar`  
  - `btnSacar`  
  - `btnExibirSaldo`

* `TMemo` — `memoLog` (histórico de ações)  
* `TPanel` — organização visual  
* `TLabel` — identificação dos campos  

Os botões de operação ficam **desabilitados** até que uma conta seja criada.

---

## 🧩 Estrutura do Código (POO)

O sistema foi desenvolvido seguindo o paradigma de **Programação Orientada a Objetos**, com separação clara entre interface, lógica e validações.

### 1. **`ContaBancaria.pas`** — Classe de Negócio

Responsável por representar a conta bancária e suas operações.

#### **Atributos privados**
* `FNumeroConta: string`
* `FNomeTitular: string`
* `FSaldo: Double`

#### **Métodos**
* `Depositar(Valor: Double)`
* `Sacar(Valor: Double)`
* `ExibirSaldo: Double`

#### **POO aplicado**
* Encapsulamento  
* Propriedades somente leitura (`read`)  
* Construtor para inicialização correta da conta  

---

### 2. **`Validador.pas`** — Classe Utilitária

Fornece validações reutilizáveis usando **métodos de classe** (sem necessidade de instanciar).

#### **Métodos**
* `CampoNaoVazio`  
* `NumeroFloatMaiorQueZero`  
* `ContaCriada`  
* `ContaJaCriada`  

#### **POO aplicado**
* Métodos estáticos (`class procedure` / `class function`)  
* Separação de responsabilidades (SRP)

---

### 3. **`TelaPrincipal.pas`** — Interface e Controle

Controla os eventos dos botões e interage com a classe `TContaBancaria`.

* Criação da conta  
* Depósito  
* Saque  
* Exibição de saldo  
* Registro de ações no log  

---

## 🚀 Como Usar

1. Abra o projeto no **Delphi**.  
2. Execute o formulário principal (`TelaPrincipal`).  
3. Preencha **número da conta** e **nome do titular**.  
4. Clique em **Criar Conta**.  
5. Informe um valor para depósito ou saque e clique no botão correspondente.  
6. O log exibirá todas as operações realizadas.

---

## 🧠 O que foi aprendido

Durante o desenvolvimento, foram aplicados conceitos como:

* **Programação Orientada a Objetos** (encapsulamento, classes, construtores, métodos).  
* Separação de responsabilidades entre UI, lógica e validações.  
* Tratamento de erros com `try/except`.  
* Uso de componentes VCL (`TEdit`, `TLabel`, `TButton`, `TMemo`).  
* Manipulação e formatação de valores numéricos.  
* Criação de logs para acompanhamento de ações.  

---

## 🧰 Tecnologias Utilizadas

* **Delphi (VCL)**  
* Componentes padrão:  
  - `TForm`  
  - `TPanel`  
  - `TEdit`  
  - `TLabel`  
  - `TButton`  
  - `TMemo`  
  - `ShowMessage`  

---

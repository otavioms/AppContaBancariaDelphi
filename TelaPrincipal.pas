unit TelaPrincipal;

interface

uses
  ContaBancaria,
  Validador,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Mask;

type
  TfrmTelaPrincipal = class(TForm)
    pnlDados: TPanel;
    pnlBotoes: TPanel;
    lblNumeroConta: TLabel;
    edtNumeroConta: TEdit;
    edtNomeTitular: TEdit;
    lblNomeTitular: TLabel;
    lblValorDepositoSaque: TLabel;
    btnCriarConta: TButton;
    btnDepositar: TButton;
    btnSacar: TButton;
    btnExibirSaldo: TButton;
    memoLog: TMemo;
    lblLog: TLabel;
    edtValorDepositoSaque: TEdit;
    procedure btnDepositarClick(Sender: TObject);
    procedure btnCriarContaClick(Sender: TObject);
    procedure btnSacarClick(Sender: TObject);
    procedure btnExibirSaldoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    Conta: TContaBancaria;
    procedure CriarConta;
    procedure AdicionarLog(const Mensagem: string);
  public
    { Public declarations }
  end;

var
  frmTelaPrincipal: TfrmTelaPrincipal;

implementation

{$R *.dfm}

{ TfrmTelaPrincipal }

procedure TfrmTelaPrincipal.AdicionarLog(const Mensagem: string);
begin
  memoLog.Lines.Add(Mensagem);
end;

procedure TfrmTelaPrincipal.CriarConta;
begin
  try
    TValidador.ContaJaCriada(Conta);
    TValidador.CampoNaoVazio(edtNumeroConta.Text, 'Número da conta');
    TValidador.CampoNaoVazio(edtNomeTitular.Text, 'Nome do titular');

    Conta := TContaBancaria.Create(edtNumeroConta.Text, edtNomeTitular.Text);


    btnDepositar.Enabled := True;
    btnSacar.Enabled := True;
    btnExibirSaldo.Enabled := True;
    edtValorDepositoSaque.Enabled := True;

    AdicionarLog(DateTimeToStr(Now) + ' - Conta criada para ' + Conta.NomeTitular + '.');
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
    end;
  end;
end;

procedure TfrmTelaPrincipal.FormCreate(Sender: TObject);
begin
  btnDepositar.Enabled := False;
  btnSacar.Enabled := False;
  btnExibirSaldo.Enabled := False;
  edtValorDepositoSaque.Enabled := False;
end;

procedure TfrmTelaPrincipal.btnCriarContaClick(Sender: TObject);
begin
  CriarConta;
end;

procedure TfrmTelaPrincipal.btnDepositarClick(Sender: TObject);
var
  valor: Double;
begin
  try
    TValidador.ContaCriada(Conta);
    valor := TValidador.NumeroFloatMaiorQueZero(edtValorDepositoSaque.Text, 'Valor do depósito');

    Conta.Depositar(valor);

    edtValorDepositoSaque.Clear;

    AdicionarLog(DateTimeToStr(Now) + ' - Depósito realizado: R$ ' + FormatFloat('#,##0.00', valor));
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
    end;
  end;
end;

procedure TfrmTelaPrincipal.btnSacarClick(Sender: TObject);
var
  valor: Double;
begin
  try
    TValidador.ContaCriada(Conta);
    valor := TValidador.NumeroFloatMaiorQueZero(edtValorDepositoSaque.Text, 'Valor do saque');

    Conta.Sacar(valor);

    edtValorDepositoSaque.Clear;

    AdicionarLog(DateTimeToStr(Now) + ' - Saque realizado: R$ ' + FormatFloat('#,##0.00', valor));
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
    end;
  end;
end;

procedure TfrmTelaPrincipal.btnExibirSaldoClick(Sender: TObject);
var
  saldo: string;
begin
  try
    TValidador.ContaCriada(Conta);
    saldo := FormatFloat('R$ #,##0.00', Conta.Saldo);
    ShowMessage('Saldo atual: ' + saldo);
    AdicionarLog(DateTimeToStr(Now) + ' - Saldo consultado: ' + saldo);
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
    end;
  end;
end;

end.

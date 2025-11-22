unit ContaBancaria;

interface

uses
  System.SysUtils;

type
  TContaBancaria = class
  private
    FNumeroConta: string;
    FNomeTitular: string;
    FSaldo: double;
  public
    constructor Create(NumeroConta: string; NomeTitular: string);

    procedure Depositar(Valor: double);
    procedure Sacar(Valor: double);
    function ExibirSaldo: Double;

    property NumeroConta: string read FNumeroConta;
    property NomeTitular: string read FNomeTitular;
    property Saldo: double read ExibirSaldo;

  end;

implementation

{ TContaBancaria }

constructor TContaBancaria.Create(NumeroConta: string; NomeTitular: string);
begin
  FNumeroConta := NumeroConta;
  FNomeTitular := NomeTitular;
  FSaldo := 0;
end;

procedure TContaBancaria.Depositar(Valor: double);
begin
  if Valor <= 0 then
    raise Exception.Create('O valor do depósito deve ser maior que zero.');

  FSaldo := FSaldo + Valor;
end;

function TContaBancaria.ExibirSaldo: Double;
begin
  Result := FSaldo;
end;

procedure TContaBancaria.Sacar(Valor: double);
begin
  if Valor <= 0 then
    raise Exception.Create('Valor do saque deve ser maior que zero.');

  if Valor > FSaldo then
    raise Exception.Create('Saldo insuficiente para realizar o saque.');

  FSaldo := FSaldo - Valor;
end;

end.

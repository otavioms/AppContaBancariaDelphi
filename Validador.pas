unit Validador;

interface

uses
  System.SysUtils;

type
  TValidador = class
  private
  public
    class procedure CampoNaoVazio(const Valor, NomeCampo: string);
    class function NumeroFloatMaiorQueZero(const ValorStr: string; NomeCampo: string): Double;
    class procedure ContaCriada(Conta: TObject);
    class procedure ContaJaCriada(Conta: TObject);
  end;

implementation

{ TValidador }

class procedure TValidador.CampoNaoVazio(const Valor, NomeCampo: string);
begin
  if Trim(Valor) = '' then
    raise Exception.Create(Format('%s não preenchido.', [NomeCampo]));
end;

class function TValidador.NumeroFloatMaiorQueZero(const ValorStr: string; NomeCampo: string): Double;
var
  valorLimpo: string;
begin
  valorLimpo := ValorStr;

  valorLimpo := StringReplace(valorLimpo, '.', '', [rfReplaceAll]);

  valorLimpo := StringReplace(valorLimpo, ',', FormatSettings.DecimalSeparator, [rfReplaceAll]);

  if not TryStrToFloat(valorLimpo, Result) then
    raise Exception.Create(Format('%s inválido.', [NomeCampo]));

  if Result <= 0 then
    raise Exception.Create(Format('%s deve ser maior que zero.', [NomeCampo]));
end;

class procedure TValidador.ContaCriada(Conta: TObject);
begin
  if not Assigned(Conta) then
    raise Exception.Create('Nenhuma conta foi criada ainda.');
end;

class procedure TValidador.ContaJaCriada(Conta: TObject);
begin
  if Assigned(Conta) then
    raise Exception.Create('Uma conta já foi criada. Não será possível criar outra.');
end;


end.


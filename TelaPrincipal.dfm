object frmTelaPrincipal: TfrmTelaPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Conta banc'#225'ria'
  ClientHeight = 293
  ClientWidth = 424
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlDados: TPanel
    Left = 0
    Top = 57
    Width = 424
    Height = 236
    Align = alClient
    TabOrder = 0
    ExplicitTop = 63
    object lblNumeroConta: TLabel
      Left = 8
      Top = 16
      Width = 96
      Height = 15
      Caption = 'N'#250'mero da conta:'
    end
    object lblNomeTitular: TLabel
      Left = 128
      Top = 16
      Width = 87
      Height = 15
      Caption = 'Nome do titular:'
    end
    object lblValorDepositoSaque: TLabel
      Left = 9
      Top = 65
      Width = 140
      Height = 15
      Caption = 'Valor para dep'#243'sito/saque:'
    end
    object lblLog: TLabel
      Left = 9
      Top = 115
      Width = 96
      Height = 15
      Caption = 'Log de opera'#231#245'es:'
    end
    object edtNumeroConta: TEdit
      Left = 8
      Top = 37
      Width = 105
      Height = 23
      TabOrder = 0
    end
    object edtNomeTitular: TEdit
      Left = 128
      Top = 37
      Width = 285
      Height = 23
      TabOrder = 1
    end
    object memoLog: TMemo
      Left = 8
      Top = 136
      Width = 405
      Height = 89
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 2
      WordWrap = False
    end
    object edtValorDepositoSaque: TEdit
      Left = 9
      Top = 86
      Width = 140
      Height = 23
      TabOrder = 3
    end
  end
  object pnlBotoes: TPanel
    Left = 0
    Top = 0
    Width = 424
    Height = 57
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 422
    object btnCriarConta: TButton
      Left = 8
      Top = 17
      Width = 90
      Height = 25
      Caption = 'Criar conta'
      TabOrder = 0
      OnClick = btnCriarContaClick
    end
    object btnDepositar: TButton
      Left = 112
      Top = 17
      Width = 90
      Height = 25
      Caption = 'Depositar'
      TabOrder = 1
      OnClick = btnDepositarClick
    end
    object btnSacar: TButton
      Left = 219
      Top = 17
      Width = 90
      Height = 25
      Caption = 'Sacar'
      TabOrder = 2
      OnClick = btnSacarClick
    end
    object btnExibirSaldo: TButton
      Left = 323
      Top = 17
      Width = 90
      Height = 25
      Caption = 'Exibir saldo'
      TabOrder = 3
      OnClick = btnExibirSaldoClick
    end
  end
end

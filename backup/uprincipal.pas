unit uprincipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  StdCtrls, Menus, uLogger, uComprovante, LConvEncoding;

type

  TOperacao = (
    CREDITO = 1,
    CREDITO_A_VISTA = 2,
    CREDITO_PARCELADO_LOJA = 3,
    CREDITO_PARCELADO_ADM = 4,
    DEBITO = 5,
    DEBITO_A_VISTA = 6,
    VENDA_GENERICA = 7,
    MENU_PRIVATE = 8,
    FROTA_COMPLETO = 9,
    LINK_PAGAMENTO = 10,
    LISTAR_LINK_PAGAMENTO = 11,
    MANUTENCAO_LINK_PAGAMENTO = 12,
    CANCELAR_TEF = 13,
    REIMPRESSAO_TEF = 14,
    REIMPRESSAO_TEF_DIRETO = 15,
    PIX = 16,
    RECARGA_CELULAR = 17,
    PARCELE_MAIS = 18,
    RELATORIO_TEF = 19,
    ATV_TEF = 20,
    ADM_TEF = 21
  );

  { TFormPrincipal }

  TFormPrincipal = class(TForm)
    btnCancelamento: TButton;
    btnCredito: TButton;
    btnCreditoAVista: TButton;
    btnCreditoParcAdm: TButton;
    btnCreditoParcLoja: TButton;
    btnDebito: TButton;
    btnDebitoAVista: TButton;
    btnGerarLink: TButton;
    btnRecargaCelular: TButton;
    btnPrivateLabel: TButton;
    btnReimpressaoDireto: TButton;
    btnAdm: TButton;
    btnFrotaCompleto: TButton;
    btnListarLink: TButton;
    btnParceleMais: TButton;
    btnAtv: TButton;
    btnRelatorio: TButton;
    btnManutencaoLink: TButton;
    btnReimpressao: TButton;
    btnVendaGenerica: TButton;
    btnPIX: TButton;
    cbILeitor: TComboBox;
    lbSTelefone: TLabel;
    lbSKm: TLabel;
    lbQtdeItensLink: TLabel;
    lbSMatricula: TLabel;
    lbQtdeItens: TLabel;
    lbSItens: TLabel;
    lbSControle: TLabel;
    lbSCnpjCliente: TLabel;
    lbSCnpjParceiro: TLabel;
    lbIParcela: TLabel;
    lbICupom: TLabel;
    lbDValor: TLabel;
    lbSNsu: TLabel;
    lbILeitor: TLabel;
    lbData: TLabel;
    lbSPlaca: TLabel;
    lbSItensLink: TLabel;
    lbSTexto: TLabel;
    Panel: TPanel;
    rbConfirmarVendas: TRadioButton;
    rbDesfazerVendas: TRadioButton;
    tabAdmLinkDePagamento: TTabSheet;
    tabFrotaCompleto: TTabSheet;
    tabAdministracao: TTabSheet;
    tabCartoes: TTabSheet;
    tabCredito: TTabSheet;
    tabDebito: TTabSheet;
    tabModalidadesLinkDePagamento: TPageControl;
    tabPrivateLabel: TTabSheet;
    tabModalidadesCartoes: TPageControl;
    tabOperacoes: TPageControl;
    tabRecargaCelular: TTabSheet;
    tabPIX: TTabSheet;
    tabLinkDePagamento: TTabSheet;
    tabGenerica: TTabSheet;
    tabGerarLinkPagamento: TTabSheet;
    tabParceleMais: TTabSheet;
    txtSTelefone: TEdit;
    txtSKm: TEdit;
    txtQtdeItensLink: TEdit;
    txtSPlaca: TEdit;
    txtSMatricula: TEdit;
    txtQtdeItens: TEdit;
    txtSItens: TEdit;
    txtSControle: TEdit;
    txtSCnpjCliente: TEdit;
    txtSCnpjParceiro: TEdit;
    txtIParcela: TEdit;
    txtICupom: TEdit;
    txtDValor: TEdit;
    txtSNsu: TEdit;
    txtData: TEdit;
    txtSItensLink: TEdit;
    txtSTexto: TEdit;
    procedure btnAdmClick(Sender: TObject);
    procedure btnAtvClick(Sender: TObject);
    procedure btnCancelamentoClick(Sender: TObject);
    procedure btnCreditoAVistaClick(Sender: TObject);
    procedure btnCreditoClick(Sender: TObject);
    procedure btnCreditoParcAdmClick(Sender: TObject);
    procedure btnCreditoParcLojaClick(Sender: TObject);
    procedure btnDebitoAVistaClick(Sender: TObject);
    procedure btnDebitoClick(Sender: TObject);
    procedure btnFrotaCompletoClick(Sender: TObject);
    procedure btnGerarLinkClick(Sender: TObject);
    procedure btnListarLinkClick(Sender: TObject);
    procedure btnManutencaoLinkClick(Sender: TObject);
    procedure btnParceleMaisClick(Sender: TObject);
    procedure btnPIXClick(Sender: TObject);
    procedure btnPrivateLabelClick(Sender: TObject);
    procedure btnRecargaCelularClick(Sender: TObject);
    procedure btnReimpressaoClick(Sender: TObject);
    procedure btnReimpressaoDiretoClick(Sender: TObject);
    procedure btnRelatorioClick(Sender: TObject);
    procedure btnVendaGenericaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ProcessarOperacoes(operacao: TOperacao);
    procedure rbConfirmarVendasClick(Sender: TObject);
    procedure rbDesfazerVendasClick(Sender: TObject);
  private
    confirmarVendas: boolean;

  public

  end;

var
  FormPrincipal: TFormPrincipal;

  // Importando funções da DLL
  function VendeCredito(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeCreditoVista(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeCreditoParcLoja(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iParcelas: Integer; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeCreditoParcAdm(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iParcelas: Integer; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeDebito(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeDebitoAVista(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendaGenerica(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function MenuPrivate(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeFrotaCompleto(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; sKM: PAnsiChar; sPlaca: PAnsiChar; sMatricula: PAnsiChar; QtdeItens: Integer; sItens: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function LinkPagamento(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iParcelas: Integer; dValor: double; iCupom: Integer; QtdeItens: Integer; sItens: PAnsiChar; sTelefone: PAnsiChar; sTexto: PAnsiChar; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function ListarLinkPagamentoPago(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function ManutencaoLinkPagamento(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function VendeCarteiraDigitalPix(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function RecargaCelular(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll'; 

  function ParceleMais(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Reimpressao(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Cancelar(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; sControle: PAnsiChar; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function ReimpressaoDireto(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; sNsu: PAnsiChar; Data: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Atv(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Adm(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; dValor: double; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Relatorio(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

  function Confirmar(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iCupom: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll'; 

  function Desfazimento(sCnpjCliente: PAnsiChar; sCNPJParceiro: PAnsiChar; iCupom: Integer; iLeitor: Integer): PAnsiChar; stdcall;
    external 'TefClientmc_x64.dll';

implementation

{$R *.lfm}

 procedure TFormPrincipal.ProcessarOperacoes(operacao: TOperacao);
 var
   // Declarando variáveis
   vLinhas, vTipos: TStringList;
   sLinha: string;
   sCNPJCliente: string;
   sCNPJParceiro: string;
   dValor: Double;
   iCupom: Integer;
   iLeitor: Integer;
   iParcelas: Integer;

   sKm: string;
   sPlaca: string;
   sMatricula: string;
   qtdeItens: Integer;
   sItens: string;
   sTelefone: string;
   sTexto: string;
   sControle: string;
   sNSU: string;
   Data: string;

   sRetorno: string;
   sRetornoStatusTransacao: string;
   sMensagemStatusTransacao: string;

   // Variaveis para armazenar os dados dos comprovantes
   cCupom: string;
   cValor: string;
   cNomeDaBandeira: string;
   cNomeDaRede: string;
   cAutorizacao: string;
   cNsu: string;
   cTipoTransacao: string;
   cQuantidadeDeParcelas: string;
   cControle: string;
   cNsuHost: string;
   cCnpjDaOperadora: string;
   cNumeroCartao: string;
   cNomeDoPortador: string;
   cValidadeDoCartao: string;
   cTextoEspecialDoCliente: string;
   cFinalizacaoOuIdPgto: string;

   // Variavel para armazenar o comprovante completo
   comprovante: string;
 begin
   TLogger.Log('Iniciando ProcessarOperacoes()');

   // Atribuindo valores as variáveis
   sCNPJCliente := txtSCnpjCliente.Text;
   sCNPJParceiro := txtSCnpjParceiro.Text;
   comprovante := '';

   iCupom := 0;
   dValor := 0;
   iParcelas := 0;
   TryStrToInt(txtICupom.Text, iCupom);
   TryStrToFloat(txtDValor.Text, dValor);
   TryStrToInt(txtIParcela.Text, iParcelas);

   sNSU := txtSNsu.Text;
   sControle := txtSControle.Text;
   Data := txtData.Text;

   // Definindo o iLeitor para a requisição
   if cbIleitor.Text = 'Default' then
   begin
     iLeitor := 0;
   end
   else if cbiLeitor.Text = 'Pinpad' then
   begin  
     iLeitor := 1;
   end
   else if cbiLeitor.Text = 'SmartPOS' then
   begin  
     iLeitor := 3;
   end
   else
   begin
     TLogger.Log('Selecione um iLeitor válido.');
     MessageDlg('ERRO', 'Selecione um iLeitor válido.', mtError, [mbOK], 0);
     Exit;
   end;

   // Verificar campos obrigatórios para todas operações
   if Trim(sCNPJCliente) = '' then
   begin
     TLogger.Log('O campo "CNPJ Cliente" não pode ficar vazio.');
     MessageDlg('ERRO', 'O campo "CNPJ Cliente" não pode ficar vazio.', mtError, [mbOK], 0);
     txtSCnpjCliente.SetFocus();
     Exit;
   end
   else
   begin
     if sCNPJCliente.Length > 14 then
     begin 
       TLogger.Log('Digite apenas números no campo "CNPJ Cliente" (max. 14 dígitos).');
       MessageDlg('ERRO', 'Digite apenas números no campo "CNPJ Cliente" (max. 14 dígitos).', mtError, [mbOK], 0);
       txtSCnpjCliente.SetFocus();
       Exit;
     end;
   end;

   if Trim(sCNPJParceiro) = '' then
   begin
     TLogger.Log('O campo "CNPJ Parceiro" não pode ficar vazio.');
     MessageDlg('ERRO', 'O campo "CNPJ Parceiro" não pode ficar vazio.', mtError, [mbOK], 0);
     txtSCnpjParceiro.SetFocus();
     Exit;
   end
   else
   begin
     if sCNPJParceiro.Length > 14 then
     begin
       TLogger.Log('Digite apenas números no campo "CNPJ Parceiro" (max. 14 dígitos).');
       MessageDlg('ERRO', 'Digite apenas números no campo "CNPJ Parceiro" (max. 14 dígitos).', mtError, [mbOK], 0);
       txtSCnpjParceiro.SetFocus();
       Exit;
     end;
   end;

   if (iCupom = 0) and (operacao <> MANUTENCAO_LINK_PAGAMENTO) then
   begin
     TLogger.Log('Verifique o campo "Cupom".'); 
     MessageDlg('ERRO', 'Verifique o campo "Cupom".', mtError, [mbOK], 0);
     txtICupom.SetFocus();
     Exit;
   end;

   try
     try
       // Processar a operação conforme recebido
       case operacao of
            CREDITO:
            begin
              TLogger.Log('Iniciando operação "CREDITO".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeCredito(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeCredito(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            CREDITO_A_VISTA:
            begin
              TLogger.Log('Iniciando operação "CREDITO A VISTA".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeCreditoVista(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeCreditoVista(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            CREDITO_PARCELADO_LOJA:
            begin
              TLogger.Log('Iniciando operação "CREDITO PARCELADO LOJA".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;
              if iParcelas = 0 then
                 iParcelas := 1;

              TLogger.Log(Format(
                'Chamou - VendeCreditoParcLoja(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeCreditoParcLoja(PChar(sCNPJCliente), PChar(sCNPJParceiro), iParcelas, dValor, iCupom, iLeitor);
            end;

            CREDITO_PARCELADO_ADM:
            begin
              TLogger.Log('Iniciando operação "CREDITO PARCELADO ADM".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;
              if iParcelas = 0 then
                 iParcelas := 1;

              TLogger.Log(Format(
                'Chamou - VendeCreditoParcAdm(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeCreditoParcAdm(PChar(sCNPJCliente), PChar(sCNPJParceiro), iParcelas, dValor, iCupom, iLeitor);
            end;

            DEBITO:
            begin
              TLogger.Log('Iniciando operação "DEBITO".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeDebito(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeDebito(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            DEBITO_A_VISTA:
            begin
              TLogger.Log('Iniciando operação "DEBITO A VISTA".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeDebitoAVista(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeDebitoAVista(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            VENDA_GENERICA:
            begin
              TLogger.Log('Iniciando operação "VENDA GENERICA".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendaGenerica(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendaGenerica(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            MENU_PRIVATE:
            begin
              TLogger.Log('Iniciando operação "MENU PRIVATE".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - MenuPrivate(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := MenuPrivate(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            FROTA_COMPLETO:
            begin
              TLogger.Log('Iniciando operação "FROTA COMPLETO".');

              sKm := txtSKm.Text;
              sPlaca := txtSPlaca.Text;
              sMatricula := txtSMatricula.Text;
              qtdeItens := 0;
              TryStrToInt(txtQtdeItens.Text, qtdeItens);
              sItens := txtSItens.Text;


              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              if Trim(sKm) = '' then
              begin
                TLogger.Log('O campo "Km" não pode ficar vazio.');
                MessageDlg('ERRO', 'O campo "Km" não pode ficar vazio.', mtError, [mbOK], 0);
                txtSKm.SetFocus();
                Exit;
              end;

              if Trim(sPlaca) = '' then
              begin
                TLogger.Log('O campo "Placa" não pode ficar vazio.');
                MessageDlg('ERRO', 'O campo "Placa" não pode ficar vazio.', mtError, [mbOK], 0);
                txtSPlaca.SetFocus();
                Exit;
              end;

              if Trim(sMatricula) = '' then
              begin
                TLogger.Log('O campo "Matricula" não pode ficar vazio.');
                MessageDlg('ERRO', 'O campo "Matricula" não pode ficar vazio.', mtError, [mbOK], 0);
                txtSMatricula.SetFocus();
                Exit;
              end;

              if qtdeItens = 0 then
              begin
                TLogger.Log('Verifique o campo "Qtde Itens".');
                MessageDlg('ERRO', 'Verifique o campo "Qtde Itens".', mtError, [mbOK], 0);
                txtQtdeItens.SetFocus();
                Exit;
              end;

              if Trim(sItens) = '' then
              begin
                TLogger.Log('O campo "Itens" não pode ficar vazio.');
                MessageDlg('ERRO', 'O campo "Itens" não pode ficar vazio.', mtError, [mbOK], 0);
                txtSItens.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeFrotaCompleto(%s, %s, %.2f, %s, %s, %s, %d, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, sKm, sPlaca, sMatricula, qtdeItens, sItens, iCupom, iLeitor]
              ));
              sRetorno := VendeFrotaCompleto(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, PChar(sKm), PChar(sPlaca), PChar(sMatricula), qtdeItens, PChar(UTF8ToCP1252(sItens)), iCupom, iLeitor);
            end;

            LINK_PAGAMENTO:
            begin
              TLogger.Log('Iniciando operação "LINK PAGAMENTO".');

              qtdeItens := 0;
              TryStrToInt(txtQtdeItensLink.Text, qtdeItens);
              sItens := txtSItensLink.Text;
              sTelefone := txtSTelefone.Text;
              sTexto := txtSTexto.Text;

              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              if iParcelas = 0 then
                 iParcelas := 1;

              if Trim(sTelefone) = '' then
              begin
                TLogger.Log('O campo "Telefone" não pode ficar vazio.');
                MessageDlg('ERRO', 'O campo "Telefone" não pode ficar vazio.', mtError, [mbOK], 0);
                txtSTelefone.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - LinkPagamento(%s, %s, %d, %.2f, %d, %d, %s, %s, %s, %d)',
                [sCNPJCliente, sCNPJParceiro, iParcelas, dValor, iCupom, qtdeItens, sItens, sTelefone, sTexto, iLeitor]
              ));
              sRetorno := LinkPagamento(PChar(sCNPJCliente), PChar(sCNPJParceiro), iParcelas, dValor, iCupom, qtdeItens, PChar(UTF8ToCP1252(sItens)), PChar(sTelefone), PChar(UTF8ToCP1252(sTexto)), iLeitor);
            end;

            LISTAR_LINK_PAGAMENTO:
            begin
              TLogger.Log('Iniciando operação "LISTAR LINK PAGAMENTO".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - ListarLinkPagamentoPago(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := ListarLinkPagamentoPago(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            MANUTENCAO_LINK_PAGAMENTO:
            begin
              TLogger.Log('Iniciando operação "MANUTENCAO LINK PAGAMENTO".');

              TLogger.Log(Format(
                'Chamou - ManutencaoLinkPagamento(%s, %s, %d)',
                [sCNPJCliente, sCNPJParceiro, iLeitor]
              ));
              sRetorno := ManutencaoLinkPagamento(PChar(sCNPJCliente), PChar(sCNPJParceiro), iLeitor);
            end;

            PIX:
            begin
              TLogger.Log('Iniciando operação "PIX".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - VendeCarteiraDigitalPix(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := VendeCarteiraDigitalPix(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            RECARGA_CELULAR:
            begin
              TLogger.Log('Iniciando operação "RECARGA CELULAR".');

              TLogger.Log(Format(
                'Chamou - RecargaCelular(%s, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, iCupom, iLeitor]
              ));
              sRetorno := RecargaCelular(PChar(sCNPJCliente), PChar(sCNPJParceiro), iCupom, iLeitor);
            end;

            PARCELE_MAIS:
            begin
              TLogger.Log('Iniciando operação "PARCELE MAIS".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - ParceleMais(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := ParceleMais(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            REIMPRESSAO_TEF:
            begin
              TLogger.Log('Iniciando operação "REIMPRESSAO TEF".');

              TLogger.Log(Format(
                'Chamou - Reimpressao(%s, %s, %d)',
                [sCNPJCliente, sCNPJParceiro, iLeitor]
              ));
              sRetorno := Reimpressao(PChar(sCNPJCliente), PChar(sCNPJParceiro), iLeitor);
            end;

            CANCELAR_TEF:
            begin
              TLogger.Log('Iniciando operação "CANCELAR TEF".');
              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - Cancelar(%s, %s, %.2f, %d, %s, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, sControle, iLeitor]
              ));
              sRetorno := Cancelar(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, PChar(sControle), iLeitor);
            end;

            REIMPRESSAO_TEF_DIRETO:
            begin
              TLogger.Log('Iniciando operação "REIMPRESSAO TEF DIRETO".');
              TLogger.Log(Format(
                'Chamou - ReimpressaoDireto(%s, %s, %s, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, sNSU, Data, iCupom, iLeitor]
              ));
              sRetorno := ReimpressaoDireto(PChar(sCNPJCliente), PChar(sCNPJParceiro), PChar(sNSU), PChar(Data), iCupom, iLeitor);
            end;

            ATV_TEF:
            begin
              TLogger.Log('Iniciando operação "ATV TEF".');
              TLogger.Log(Format(
                'Chamou - Atv(%s, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, iCupom, iLeitor]
              ));
              sRetorno := Atv(PChar(sCNPJCliente), PChar(sCNPJParceiro), iCupom, iLeitor);
            end;

            ADM_TEF:
            begin
              TLogger.Log('Iniciando operação "ADM TEF".');

              if dValor = 0 then
              begin
                TLogger.Log('Verifique o campo "Valor".');
                MessageDlg('ERRO', 'Verifique o campo "Valor".', mtError, [mbOK], 0);
                txtDValor.SetFocus();
                Exit;
              end;

              TLogger.Log(Format(
                'Chamou - Adm(%s, %s, %.2f, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, dValor, iCupom, iLeitor]
              ));
              sRetorno := Adm(PChar(sCNPJCliente), PChar(sCNPJParceiro), dValor, iCupom, iLeitor);
            end;

            RELATORIO_TEF:
            begin
              TLogger.Log('Iniciando operação "RELATORIO_TEF".');

              TLogger.Log(Format(
                'Chamou - Relatorio(%s, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, iCupom, iLeitor]
              ));
              sRetorno := Relatorio(PChar(sCNPJCliente), PChar(sCNPJParceiro), iCupom, iLeitor);
            end;


       end;

       if Trim(sRetorno) = '' then
         Exit;

       // Processar retorno
       TLogger.Log('Retorno - ' + sRetorno);

       // Inicializar listas
       vLinhas := TStringList.Create;
       vTipos := TStringList.Create;

       sRetorno := StringReplace(sRetorno, sLineBreak, '¬', [rfReplaceAll]);
       try
        vLinhas.Delimiter := #172;
        vLinhas.StrictDelimiter := True;
        vLinhas.DelimitedText := sRetorno;

        for sLinha in vLinhas do
        begin
          vTipos.Clear;
          vTipos.Delimiter := ';';
          vTipos.StrictDelimiter := True;
          vTipos.DelimitedText := sLinha;

          // Obtendo status da transação
          if vTipos[0] = 'S' then
          begin
            sRetornoStatusTransacao := vTipos[1];
            sMensagemStatusTransacao := vTipos[2];

            // Ocorreu um erro.
            if sRetornoStatusTransacao = '0' then
            begin
              TLogger.Log(sMensagemStatusTransacao);
              MessageDlg(sMensagemStatusTransacao, mtError, [mbOK], 0);
              Exit;
            end
            // Possui cupom/comprovante gerado
            else if sRetornoStatusTransacao = '1' then
            begin
              TLogger.Log(sMensagemStatusTransacao);
              MessageDlg(sMensagemStatusTransacao, mtInformation, [mbOK], 0);
            end
            // Não retornou cupom/comprovante.
            else if sRetornoStatusTransacao = '2' then
            begin
              TLogger.Log(sMensagemStatusTransacao);
              MessageDlg(sMensagemStatusTransacao, mtInformation, [mbOK], 0);
              Exit;
            end
            else
            begin
              TLogger.Log('Retorno fora do esperado.');
              MessageDlg('Retorno fora do esperado.', mtError, [mbOK], 0);
              Exit;
            end;
          end
          // Obtendo dados do comprovante
          else if vTipos[0] = 'C' then
          begin
            cCupom := vTipos[1];
            cValor := vTipos[2];
            cNomeDaBandeira := vTipos[3];
            cNomeDaRede := vTipos[4];
            cAutorizacao := vTipos[5];
            cNsu := vTipos[6];
            cTipoTransacao := vTipos[7];
            cQuantidadeDeParcelas := vTipos[8];
            cControle := vTipos[9];
            cNsuHost := vTipos[10];
            cCnpjDaOperadora := vTipos[11];
            cNumeroCartao := vTipos[12];
            cNomeDoPortador := vTipos[13];
            cValidadeDoCartao := vTipos[14];
            cTextoEspecialDoCliente := vTipos[15];
            cFinalizacaoOuIdPgto := vTipos[16];
          end
          // linhas do comprovante a serem impressas
          else if vTipos[0] = 'I' then
          begin
            comprovante := comprovante + StringReplace(vTipos[1], '"', '', [rfReplaceAll]) + sLineBreak;
          end
          else
          begin
            TLogger.Log('Retorno fora do esperado.');
            MessageDlg('Retorno fora do esperado.', mtError, [mbOK], 0);
            Exit;
          end;
        end;
        finally
        vLinhas.Free;
        vTipos.Free;
        end;

        // Exibir comprovante na tela
        try
         with TFormComprovante.Create(nil) do
            try
              MostrarMensagem(comprovante);
              ShowModal;
            finally
              Free;
            end;
        except
           on E: Exception do
           begin 
              TLogger.Log('Erro ao exibir o comprovante: ' + E.Message);
              MessageDlg('ERRO', 'Erro ao exibir o comprovante: ' + E.Message, mtError, [mbOK], 0);
           end;
        end;

        // Confirmar a operação
        if confirmarVendas then
        begin
          TLogger.Log(Format(
                'Chamou - Confirmar(%s, %s, %d)',
                [sCNPJCliente, sCNPJParceiro, iCupom]
              ));
          sRetorno := Confirmar(PChar(sCNPJCliente), PChar(sCNPJParceiro), iCupom);
        end
        // Desfazer a operação
        else
        begin
          TLogger.Log(Format(
                'Chamou - Desfazimento(%s, %s, %d, %d)',
                [sCNPJCliente, sCNPJParceiro, iCupom, iLeitor]
              ));
          sRetorno := Desfazimento(PChar(sCNPJCliente), PChar(sCNPJParceiro), iCupom, iLeitor);
        end;

       // Processar retorno
       TLogger.Log('Retorno - ' + sRetorno);

       // Inicializar listas
       vLinhas := TStringList.Create;
       vTipos := TStringList.Create;

       sRetorno := StringReplace(sRetorno, sLineBreak, '¬', [rfReplaceAll]);
       try
        vLinhas.Delimiter := #172;
        vLinhas.StrictDelimiter := True;
        vLinhas.DelimitedText := sRetorno;

        for sLinha in vLinhas do
        begin
          vTipos.Clear;
          vTipos.Delimiter := ';';
          vTipos.StrictDelimiter := True;
          vTipos.DelimitedText := sLinha;

          // Obtendo status da transação
          if vTipos[0] = 'S' then
          begin
            sRetornoStatusTransacao := vTipos[1];
            sMensagemStatusTransacao := vTipos[2];

            // Ocorreu um erro.
            if sRetornoStatusTransacao = '0' then
            begin
              TLogger.Log(sMensagemStatusTransacao);
              MessageDlg(sMensagemStatusTransacao, mtError, [mbOK], 0);
              Exit;
            end
            // Não retornou cupom/comprovante.
            else if sRetornoStatusTransacao = '2' then
            begin
              TLogger.Log(sMensagemStatusTransacao);
              MessageDlg(sMensagemStatusTransacao, mtInformation, [mbOK], 0);
              Exit;
            end
            else
            begin
              TLogger.Log('Retorno fora do esperado.');
              MessageDlg('Retorno fora do esperado.', mtError, [mbOK], 0);
              Exit;
            end;
          end
          else
          begin
            TLogger.Log('Retorno fora do esperado.');
            MessageDlg('Retorno fora do esperado.', mtError, [mbOK], 0);
            Exit;
          end;
        end;
        finally
        vLinhas.Free;
        vTipos.Free;
        end;
     except
        on E: Exception do
        begin
          TLogger.Log('Erro ao Processar Operações: ' + E.Message);
          MessageDlg('ERRO', 'Erro ao Processar Operações: ' + E.Message, mtError, [mbOK], 0);
        end;
     end;
   finally
   end;
 end;

procedure TFormPrincipal.rbConfirmarVendasClick(Sender: TObject);
begin
  if rbConfirmarVendas.Checked then
  begin
    // Será Confirmado a operação
    ConfirmarVendas := true;

    // Marcando para confirmar a operação
    TLogger.Log('Marcando para confirmar a operação');
  end;
end;

procedure TFormPrincipal.rbDesfazerVendasClick(Sender: TObject);
begin
  if rbDesfazerVendas.Checked then
  begin
    // Será Desfeito a operação
    ConfirmarVendas := false;

    // Marcando para desfazer a operação
    TLogger.Log('Marcando para desfazer a operação');
  end;
end;

 { TFormPrincipal }

 procedure TFormPrincipal.btnCreditoClick(Sender: TObject);
 begin
   ProcessarOperacoes(CREDITO);
 end;

procedure TFormPrincipal.btnCreditoParcLojaClick(Sender: TObject);
begin
  ProcessarOperacoes(CREDITO_PARCELADO_LOJA);
end;

procedure TFormPrincipal.btnDebitoAVistaClick(Sender: TObject);
begin
  ProcessarOperacoes(DEBITO_A_VISTA);
end;

procedure TFormPrincipal.btnDebitoClick(Sender: TObject);
begin
  ProcessarOperacoes(DEBITO);
end;

procedure TFormPrincipal.btnFrotaCompletoClick(Sender: TObject);
begin
  ProcessarOperacoes(FROTA_COMPLETO);
end;

procedure TFormPrincipal.btnGerarLinkClick(Sender: TObject);
begin
  ProcessarOperacoes(LINK_PAGAMENTO);
end;

procedure TFormPrincipal.btnListarLinkClick(Sender: TObject);
begin
  ProcessarOperacoes(LISTAR_LINK_PAGAMENTO);
end;

procedure TFormPrincipal.btnManutencaoLinkClick(Sender: TObject);
begin
  ProcessarOperacoes(MANUTENCAO_LINK_PAGAMENTO);
end;

procedure TFormPrincipal.btnParceleMaisClick(Sender: TObject);
begin
  ProcessarOperacoes(PARCELE_MAIS);
end;

procedure TFormPrincipal.btnPIXClick(Sender: TObject);
begin
  ProcessarOperacoes(PIX);
end;

procedure TFormPrincipal.btnPrivateLabelClick(Sender: TObject);
begin
  ProcessarOperacoes(MENU_PRIVATE);
end;

procedure TFormPrincipal.btnRecargaCelularClick(Sender: TObject);
begin
  ProcessarOperacoes(RECARGA_CELULAR);
end;

procedure TFormPrincipal.btnReimpressaoClick(Sender: TObject);
begin
  ProcessarOperacoes(REIMPRESSAO_TEF);
end;

procedure TFormPrincipal.btnReimpressaoDiretoClick(Sender: TObject);
begin
  ProcessarOperacoes(REIMPRESSAO_TEF_DIRETO);
end;

procedure TFormPrincipal.btnRelatorioClick(Sender: TObject);
begin
  ProcessarOperacoes(RELATORIO_TEF);
end;

procedure TFormPrincipal.btnVendaGenericaClick(Sender: TObject);
begin
  ProcessarOperacoes(VENDA_GENERICA);
end;

procedure TFormPrincipal.btnCreditoAVistaClick(Sender: TObject);
begin
  ProcessarOperacoes(CREDITO_A_VISTA);
end;

procedure TFormPrincipal.btnCancelamentoClick(Sender: TObject);
begin
  ProcessarOperacoes(CANCELAR_TEF);
end;

procedure TFormPrincipal.btnAtvClick(Sender: TObject);
begin
  ProcessarOperacoes(ATV_TEF);
end;

procedure TFormPrincipal.btnAdmClick(Sender: TObject);
begin
  ProcessarOperacoes(ADM_TEF);
end;

procedure TFormPrincipal.btnCreditoParcAdmClick(Sender: TObject);
begin
  ProcessarOperacoes(CREDITO_PARCELADO_ADM);
end;

procedure TFormPrincipal.FormCreate(Sender: TObject);
begin
  TLogger.Log('Aplicação Iniciada!');
  rbConfirmarVendas.Checked := true; // Padrão será para confirmar as vendas

  // Preencher com a data de hoje (Usado na Reimpressão Direto)
  txtData.Text := FormatDateTime('dd/mm/yyyy', Now);

end;

end.


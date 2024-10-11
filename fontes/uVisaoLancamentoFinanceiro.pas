unit uVisaoLancamentoFinanceiro;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, AdvGlowButton, StdCtrls,
  Mask, JvExMask, JvToolEdit, AdvToolBar, ExtCtrls;

type
  TfVisaoLancamentoFinanceiro = class(TForm)
    Panel1: TPanel;
    Shape1: TShape;
    lbTotalRat: TLabel;
    Image1: TImage;
    Image2: TImage;
    Label1: TLabel;
    Label2: TLabel;
    lbTotalRatSelecionado: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label5: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    btPesquisar: TAdvGlowButton;
    cbTipo: TcxImageComboBox;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    AdvToolBarContainer1: TAdvToolBarContainer;
    sbAlteraColuna: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbNovo: TAdvGlowButton;
    sbImprimirFatura: TAdvGlowButton;
    sbImprimirRat: TAdvGlowButton;
    AdvToolBarContainer3: TAdvToolBarContainer;
    sbFaturarRat: TAdvGlowButton;
    sbGraficoHoras: TAdvGlowButton;
    sbEstornarRat: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoLancamentoFinanceiro: TfVisaoLancamentoFinanceiro;

implementation

uses uFuncCustom;

{$R *.dfm}

procedure TfVisaoLancamentoFinanceiro.FormShow(Sender: TObject);
begin
  Ajustatela( fVisaoLancamentoFinanceiro );

//  CarregaGridj( dbRat );

  sbNovo.Caption         := '';
  sbEditar.Caption       := '';
  sbExcluir.Caption      := '';
  sbAlteraColuna.Caption := '';
end;

end.

unit uGraficoDRE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, TeEngine, Series, TeeProcs, Chart, AdvGlowButton, StdCtrls,
  ExtCtrls, AdvToolBar, TeePrevi;

type
  TfGraficoDRE = class(TForm)
    pnlBotoes: TAdvDockPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    cb3D: TCheckBox;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    chDRE: TChart;
    BarSeries1: TBarSeries;
    procedure MontaGrafico;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cb3DClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fGraficoDRE: TfGraficoDRE;

implementation

uses udmDRE, uMain, uFuncCustom;

{$R *.dfm}

{ TfGraficoDRE }

procedure TfGraficoDRE.MontaGrafico;
begin
  with dmDRE do
  begin
    chDRE.Series[0].Clear;

    if cdsDRE.IsEmpty then
      Exit;

    cdsDRE.DisableControls;
    cdsDRE.Last;

    while not cdsDRE.Bof do
    begin
      chDRE.Series[0].Add(cdsDRE.FieldByName('LUCROLIQUIDO').AsFloat, cdsDRE.FieldByName('NOMECOLABORADOR').AsString);
      cdsDRE.Prior;
    end;

    cdsDRE.First;
    cdsDRE.EnableControls;
  end;
end;

procedure TfGraficoDRE.FormShow(Sender: TObject);
begin
  Ajustatela( fGraficoDRE );

  MontaGrafico;
end;

procedure TfGraficoDRE.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fGraficoDRE );

  fGraficoDRE := Nil;
  Action := caFree;
end;

procedure TfGraficoDRE.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfGraficoDRE.cb3DClick(Sender: TObject);
begin
  chDRE.View3D := cb3D.Checked;
end;

procedure TfGraficoDRE.AdvGlowButton1Click(Sender: TObject);
begin
  ChartPreview(Self, chDRE);
end;

end.

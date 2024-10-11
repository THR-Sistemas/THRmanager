unit uMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, ImgList, Menus, ShellApi, ExtCtrls, DB,
  DBTables, RXCtrls, Grids, DBGridEh, ppFormWrapper, ppRptExp, ppEndUsr,
  ppComm, ppRelatv, ppProd, ppClass, ppReport, ppBands, ppCache, ppDsgnDB,
  ppDB, ppDBPipe, ppDBBDE, StdCtrls, ppModule, daDataModule, daDataView,
  daQueryDataView, daDBBDE, daMetaData, ppStrtch, ppViewr, raIDE, ppPrnabl,
  daIDE, ppDsgner, ppCTDsgn, DBGrids, ActnList, daSQl, ppTypes, ppCtrls, ppSubRpt,
  ppRptExpCommon, JclShell,
  ppVar, raCodMod, ppRegion, LbCipher, LbClass, Mask, MapiControl,
  madExceptVcl, TXComp, ppParameter, DBCtrls, RXDBCtrl, RxLookup, RxDBComb,
  ActnMan, ActnCtrls, ActnMenus, XPStyleActnCtrls,
  JvImageList, StdStyleActnCtrls, CustomizeDlg, JvExForms,
  JvCustomItemViewer, JvImageListViewer, daSQLBuilder, ppASField,
  JvExControls, JvComponent, JvDBLookup, JvDBComboBox, JvDBControls, TXRB,
  JvSpeedButton, AdvToolBar, AdvStickyPopupMenu, AdvOfficeStatusBar,
  AdvOfficeStatusBarStylers, AdvMenus, AdvMenuStylers, AdvGlowButton,
  AdvToolBarStylers, AdvShapeButton, AdvPreviewMenu,
  AdvPreviewMenuStylers, jpeg, dxGDIPlusClasses;

type
  TfMain = class(TForm)
    Timer1: TTimer;
    Lista: TActionList;
    A0101: TAction;
    A0102: TAction;
    A0301: TAction;
    A0103: TAction;
    A030101: TAction;
    A030102: TAction;
    A030103: TAction;
    A030104: TAction;
    A030105: TAction;
    A030106: TAction;
    A030107: TAction;
    A030108: TAction;
    A030109: TAction;
    A0201: TAction;
    A0202: TAction;
    A0203: TAction;
    A020101: TAction;
    A020102: TAction;
    A020103: TAction;
    A020104: TAction;
    A020105: TAction;
    A020106: TAction;
    A020201: TAction;
    A020202: TAction;
    A020203: TAction;
    A020204: TAction;
    A020205: TAction;
    A020206: TAction;
    A020301: TAction;
    A020302: TAction;
    A020303: TAction;
    A020304: TAction;
    A020305: TAction;
    A020306: TAction;
    Shape20: TShape;
    Shape7: TShape;
    Shape26: TShape;
    Shape25: TShape;
    Shape24: TShape;
    Shape4: TShape;
    Shape9: TShape;
    Label5: TLabel;
    Shape10: TShape;
    Shape6: TShape;
    Label7: TLabel;
    Shape5: TShape;
    Label8: TLabel;
    Shape3: TShape;
    Label1: TLabel;
    Shape2: TShape;
    Shape15: TShape;
    Label2: TLabel;
    Shape16: TShape;
    Shape22: TShape;
    Label10: TLabel;
    Shape23: TShape;
    Shape29: TShape;
    Shape18: TShape;
    Shape17: TShape;
    Shape8: TShape;
    Shape13: TShape;
    Label3: TLabel;
    Shape14: TShape;
    Label9: TLabel;
    Shape19: TShape;
    Shape21: TShape;
    Shape27: TShape;
    Label4: TLabel;
    Shape28: TShape;
    A0501: TAction;
    A0104: TAction;
    A0401: TAction;
    AdvStickyPopupMenu1: TAdvStickyPopupMenu;
    AdvMenuStyler1: TAdvMenuStyler;
    AdvOfficeStatusBarOfficeStyler2: TAdvOfficeStatusBarOfficeStyler;
    AdvToolBarOfficeStyler1: TAdvToolBarOfficeStyler;
    pmJanela: TAdvPopupMenu;
    Cascata2: TMenuItem;
    FechaTodas2: TMenuItem;
    Organizar2: TMenuItem;
    Horizontal1: TMenuItem;
    Vertical2: TMenuItem;
    AdvPreviewMenu1: TAdvPreviewMenu;
    AdvPreviewMenuOfficeStyler1: TAdvPreviewMenuOfficeStyler;
    AdvToolBarFantasyStyler1: TAdvToolBarFantasyStyler;
    AdvPopupMenu1: TAdvPopupMenu;
    Office2003Azul1: TMenuItem;
    Office2003Classico1: TMenuItem;
    Office2003Verde1: TMenuItem;
    Office2003Cinza1: TMenuItem;
    Office2007Azul1: TMenuItem;
    Office2007Preto1: TMenuItem;
    Office2007Prata1: TMenuItem;
    WindowsXP11: TMenuItem;
    WindowsXP21: TMenuItem;
    WindowsXP31: TMenuItem;
    Shape1: TShape;
    ppReportExplorer1: TppReportExplorer;
    qryItem: TQuery;
    qryItemITEM_ID: TAutoIncField;
    qryItemFOLDER_ID: TIntegerField;
    qryItemITEM_NAME: TStringField;
    qryItemITEM_SIZE: TIntegerField;
    qryItemITEM_TYPE: TIntegerField;
    qryItemMODIFIED: TDateTimeField;
    qryItemDELETED: TDateTimeField;
    dsqryItem: TDataSource;
    pqryItem: TppBDEPipeline;
    pqryItemppField1: TppField;
    pqryItemppField2: TppField;
    pqryItemppField3: TppField;
    pqryItemppField4: TppField;
    pqryItemppField5: TppField;
    pqryItemppField6: TppField;
    pqryItemppField7: TppField;
    qryItemUpdate: TQuery;
    qryItemUpdateITEM_ID: TAutoIncField;
    qryItemUpdateFOLDER_ID: TIntegerField;
    qryItemUpdateITEM_NAME: TStringField;
    qryItemUpdateITEM_SIZE: TIntegerField;
    qryItemUpdateITEM_TYPE: TIntegerField;
    qryItemUpdateMODIFIED: TDateTimeField;
    qryItemUpdateDELETED: TDateTimeField;
    qryItemUpdateTEMPLATE: TBlobField;
    dsItemUpdate: TDataSource;
    plItemUpdate: TppBDEPipeline;
    plItemUpdateppField1: TppField;
    plItemUpdateppField2: TppField;
    plItemUpdateppField3: TppField;
    plItemUpdateppField4: TppField;
    plItemUpdateppField5: TppField;
    plItemUpdateppField6: TppField;
    plItemUpdateppField7: TppField;
    plItemUpdateppField8: TppField;
    tblFolder: TTable;
    dsFolder: TDataSource;
    plFolder: TppBDEPipeline;
    plFolderppField1: TppField;
    plFolderppField2: TppField;
    plFolderppField3: TppField;
    plFolderppField4: TppField;
    tblTable: TTable;
    dsTable: TDataSource;
    plTable: TppBDEPipeline;
    tblField: TTable;
    dsField: TDataSource;
    plField: TppBDEPipeline;
    tblJoin: TTable;
    dsJoin: TDataSource;
    plJoin: TppBDEPipeline;
    plJoinppField1: TppField;
    plJoinppField2: TppField;
    plJoinppField3: TppField;
    plJoinppField4: TppField;
    plJoinppField5: TppField;
    plJoinppField6: TppField;
    ppDataDictionary1: TppDataDictionary;
    ppDesigner1: TppDesigner;
    ppReport1: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppParameterList1: TppParameterList;
    N1: TMenuItem;
    ImageFundo: TImage;
    AdvToolBarPager1: TAdvToolBarPager;
    AdvPage4: TAdvPage;
    AdvPage1: TAdvPage;
    AdvToolBar5: TAdvToolBar;
    AdvGlowButton6: TAdvGlowButton;
    AdvPage2: TAdvPage;
    AdvToolBar4: TAdvToolBar;
    AdvGlowButton7: TAdvGlowButton;
    AdvPage3: TAdvPage;
    AdvToolBar1: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton3: TAdvGlowButton;
    qaAjuda: TAdvQuickAccessToolBar;
    tbbJanela: TAdvToolBarButton;
    sbIniciar: TAdvShapeButton;
    AdvToolBar8: TAdvToolBar;
    AdvPage6: TAdvPage;
    AdvToolBar3: TAdvToolBar;
    A0701: TAction;
    A070101: TAction;
    A070102: TAction;
    A070103: TAction;
    A070104: TAction;
    A070105: TAction;
    A070106: TAction;
    AdvGlowButton8: TAdvGlowButton;
    A0801: TAction;
    A080101: TAction;
    A080102: TAction;
    A080103: TAction;
    A080104: TAction;
    A080105: TAction;
    A080106: TAction;
    AdvToolBar6: TAdvToolBar;
    AdvGlowButton9: TAdvGlowButton;
    A0802: TAction;
    A080201: TAction;
    A080202: TAction;
    A080203: TAction;
    A080204: TAction;
    A080205: TAction;
    A080206: TAction;
    AdvGlowButton10: TAdvGlowButton;
    A0803: TAction;
    A080301: TAction;
    A080302: TAction;
    A080303: TAction;
    A080304: TAction;
    A080305: TAction;
    A080306: TAction;
    AdvGlowButton11: TAdvGlowButton;
    A0804: TAction;
    A080401: TAction;
    A080402: TAction;
    A080403: TAction;
    A080404: TAction;
    A080405: TAction;
    A080406: TAction;
    A0901: TAction;
    AdvPage7: TAdvPage;
    AdvToolBar7: TAdvToolBar;
    AdvGlowButton12: TAdvGlowButton;
    A090101: TAction;
    A090102: TAction;
    A090103: TAction;
    A090104: TAction;
    A090105: TAction;
    A090106: TAction;
    AdvGlowButton13: TAdvGlowButton;
    A0702: TAction;
    A070201: TAction;
    A070202: TAction;
    A070203: TAction;
    A070204: TAction;
    A070205: TAction;
    A070206: TAction;
    AdvToolBar9: TAdvToolBar;
    AdvGlowButton15: TAdvGlowButton;
    A0703: TAction;
    A090107: TAction;
    A090108: TAction;
    A090109: TAction;
    A0805: TAction;
    A080501: TAction;
    A080502: TAction;
    A080503: TAction;
    A080504: TAction;
    A080505: TAction;
    A080506: TAction;
    A090110: TAction;
    AdvPage8: TAdvPage;
    AdvToolBar10: TAdvToolBar;
    AdvGlowButton16: TAdvGlowButton;
    A1001: TAction;
    AdvGlowButton5: TAdvGlowButton;
    A1002: TAction;
    AdvGlowButton17: TAdvGlowButton;
    A0806: TAction;
    A080601: TAction;
    A080602: TAction;
    A080603: TAction;
    A080604: TAction;
    A080605: TAction;
    A080606: TAction;
    A0302: TAction;
    AdvToolBar2: TAdvToolBar;
    AdvGlowButton4: TAdvGlowButton;
    AdvToolBar11: TAdvToolBar;
    AdvGlowButton18: TAdvGlowButton;
    AdvGlowButton19: TAdvGlowButton;
    A0303: TAction;
    A030201: TAction;
    A030202: TAction;
    AdvToolBar12: TAdvToolBar;
    AdvGlowButton20: TAdvGlowButton;
    A0304: TAction;
    AdvGlowButton21: TAdvGlowButton;
    A0305: TAction;
    AdvGlowButton22: TAdvGlowButton;
    A0306: TAction;
    AdvToolBar13: TAdvToolBar;
    AdvGlowButton14: TAdvGlowButton;
    AdvGlowButton23: TAdvGlowButton;
    A0807: TAction;
    A080701: TAction;
    A080702: TAction;
    A080703: TAction;
    A080704: TAction;
    A080705: TAction;
    A080706: TAction;
    AdvGlowButton24: TAdvGlowButton;
    A0808: TAction;
    A080801: TAction;
    A080802: TAction;
    A080803: TAction;
    A080804: TAction;
    A080805: TAction;
    A080806: TAction;
    AdvToolBar14: TAdvToolBar;
    A0902: TAction;
    AdvGlowButton26: TAdvGlowButton;
    A0307: TAction;
    AdvToolBar15: TAdvToolBar;
    AdvGlowButton27: TAdvGlowButton;
    A0308: TAction;
    AdvToolBar16: TAdvToolBar;
    AdvGlowButton28: TAdvGlowButton;
    AdvGlowButton29: TAdvGlowButton;
    A0809: TAction;
    A080901: TAction;
    A080902: TAction;
    A080903: TAction;
    A080904: TAction;
    A080905: TAction;
    A080906: TAction;
    A0810: TAction;
    A081001: TAction;
    A081002: TAction;
    A081003: TAction;
    A081004: TAction;
    A081005: TAction;
    A081006: TAction;
    AdvToolBar17: TAdvToolBar;
    AdvGlowButton30: TAdvGlowButton;
    A0903: TAction;
    A090301: TAction;
    A090302: TAction;
    A090303: TAction;
    A090304: TAction;
    A090305: TAction;
    A090306: TAction;
    AdvGlowButton31: TAdvGlowButton;
    AdvGlowButton25: TAdvGlowButton;
    A0309: TAction;
    AdvGlowButton32: TAdvGlowButton;
    A0811: TAction;
    A081102: TAction;
    A081103: TAction;
    A081104: TAction;
    A081105: TAction;
    A081106: TAction;
    A081101: TAction;
    AdvGlowButton33: TAdvGlowButton;
    A0904: TAction;
    A090401: TAction;
    A090402: TAction;
    A090403: TAction;
    A090404: TAction;
    A090405: TAction;
    A090406: TAction;
    AdvGlowButton34: TAdvGlowButton;
    A0310: TAction;
    A031001: TAction;
    A031002: TAction;
    AdvToolBar18: TAdvToolBar;
    AdvGlowButton35: TAdvGlowButton;
    A0311: TAction;
    AdvToolBar19: TAdvToolBar;
    AdvGlowButton36: TAdvGlowButton;
    A0704: TAction;
    A070401: TAction;
    A070402: TAction;
    A070403: TAction;
    A070404: TAction;
    A070405: TAction;
    A070406: TAction;
    stb: TAdvOfficeStatusBar;
    AdvGlowButton37: TAdvGlowButton;
    A0812: TAction;
    A081201: TAction;
    A081202: TAction;
    A081203: TAction;
    A081204: TAction;
    A081205: TAction;
    A081206: TAction;
    A0312: TAction;
    AdvGlowButton38: TAdvGlowButton;
    A0705: TAction;
    A070501: TAction;
    A070502: TAction;
    A070503: TAction;
    A070504: TAction;
    A070505: TAction;
    A070506: TAction;
    AdvGlowButton39: TAdvGlowButton;
    AdvGlowButton40: TAdvGlowButton;
    A090501: TAction;
    A090502: TAction;
    A090503: TAction;
    A090504: TAction;
    A090505: TAction;
    A090506: TAction;
    A090507: TAction;
    A0813: TAction;
    A081301: TAction;
    A081302: TAction;
    A081303: TAction;
    A081304: TAction;
    A081305: TAction;
    A081306: TAction;
    AdvGlowButton41: TAdvGlowButton;
    A0905: TAction;
    A0906: TAction;
    A090601: TAction;
    A090602: TAction;
    A090603: TAction;
    A090604: TAction;
    A090605: TAction;
    A090606: TAction;
    AdvGlowButton42: TAdvGlowButton;
    Image1: TImage;    procedure Sair1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure SelecionaEmpresa1Click(Sender: TObject);
    procedure AdicionaMenu( Sender : TObject );
    procedure ShowFormMenu( Sender : TObject );
    procedure DeletaMenu( Sender : TObject );
    procedure FechaTodas1Click(Sender: TObject);
    procedure FechaTodas(Sender: TObject);
    procedure A0101Execute(Sender: TObject);
    procedure A0102Execute(Sender: TObject);
    procedure A0103Execute(Sender: TObject);
    procedure A0301Execute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DeletaUsuarios(Sender: TObject);
    procedure MudaFonteTiraGrifado(query : TQuery; form : TForm);
    procedure MudaFonteGrifa(query : TQuery; form : TForm);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ClientWndProc(var Message: TMessage);
    procedure FormShow(Sender: TObject);
    procedure ActionToolBar1DblClick(Sender: TObject);
    procedure CustonClose(Sender: TObject);
    procedure DisplayHint(Sender: TObject);
    procedure Acesso1Click(Sender: TObject);
    procedure A0201Execute(Sender: TObject);
    procedure A0202Execute(Sender: TObject);
    procedure A0203Execute(Sender: TObject);
    procedure GeraRelatorioComParametro;
    procedure MontaParam(SQL : String);
    procedure ppReport1InitializeParameters(Sender: TObject;
      var aCancel: Boolean);
    procedure A020101Execute(Sender: TObject);
    procedure A020103Execute(Sender: TObject);
    procedure A020104Execute(Sender: TObject);
    procedure A020105Execute(Sender: TObject);
    procedure A020106Execute(Sender: TObject);
    procedure A020201Execute(Sender: TObject);
    procedure A020203Execute(Sender: TObject);
    procedure A020204Execute(Sender: TObject);
    procedure A020205Execute(Sender: TObject);
    procedure A020206Execute(Sender: TObject);
    procedure A020301Execute(Sender: TObject);
    procedure A020303Execute(Sender: TObject);
    procedure A020304Execute(Sender: TObject);
    procedure A020305Execute(Sender: TObject);
    procedure A020306Execute(Sender: TObject);
    procedure A0501Execute(Sender: TObject);
    procedure A0104Execute(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Contedo1Click(Sender: TObject);
    procedure Execute(F: String);
    procedure A0401Execute(Sender: TObject);
    procedure Cascata1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
    procedure Horizon1Click(Sender: TObject);
    procedure AdvToolBarPager1DblClick(Sender: TObject);
    procedure AdvToolBarPager1Collaps(Sender: TObject);
    procedure AdvToolBarPager1Expand(Sender: TObject);
    procedure Cascata2Click(Sender: TObject);
    procedure FechaTodas2Click(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical2Click(Sender: TObject);
    procedure MudaCor;
    procedure Office2003Azul1Click(Sender: TObject);
    procedure Office2003Classico1Click(Sender: TObject);
    procedure Office2003Verde1Click(Sender: TObject);
    procedure Office2003Cinza1Click(Sender: TObject);
    procedure Office2007Azul1Click(Sender: TObject);
    procedure Office2007Preto1Click(Sender: TObject);
    procedure Office2007Prata1Click(Sender: TObject);
    procedure WindowsXP11Click(Sender: TObject);
    procedure WindowsXP21Click(Sender: TObject);
    procedure WindowsXP31Click(Sender: TObject);
    procedure Esconde_Barra_Tarefa(EstadoBarra:  Boolean);
    procedure AdvToolBarPager1MaxButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure A0701Execute(Sender: TObject);
    procedure A070101Execute(Sender: TObject);
    procedure A070103Execute(Sender: TObject);
    procedure A070104Execute(Sender: TObject);
    procedure A070105Execute(Sender: TObject);
    procedure A070106Execute(Sender: TObject);
    procedure A0801Execute(Sender: TObject);
    procedure A080101Execute(Sender: TObject);
    procedure A080103Execute(Sender: TObject);
    procedure A080104Execute(Sender: TObject);
    procedure A080105Execute(Sender: TObject);
    procedure A080106Execute(Sender: TObject);
    procedure A0802Execute(Sender: TObject);
    procedure A080201Execute(Sender: TObject);
    procedure A080203Execute(Sender: TObject);
    procedure A080204Execute(Sender: TObject);
    procedure A080205Execute(Sender: TObject);
    procedure A080206Execute(Sender: TObject);
    procedure A0803Execute(Sender: TObject);
    procedure A080301Execute(Sender: TObject);
    procedure A080303Execute(Sender: TObject);
    procedure A080304Execute(Sender: TObject);
    procedure A080305Execute(Sender: TObject);
    procedure A080306Execute(Sender: TObject);
    procedure A0804Execute(Sender: TObject);
    procedure A080401Execute(Sender: TObject);
    procedure A080403Execute(Sender: TObject);
    procedure A080404Execute(Sender: TObject);
    procedure A080405Execute(Sender: TObject);
    procedure A080406Execute(Sender: TObject);
    procedure A0901Execute(Sender: TObject);
    procedure A090101Execute(Sender: TObject);
    procedure A090103Execute(Sender: TObject);
    procedure A090104Execute(Sender: TObject);
    procedure A090105Execute(Sender: TObject);
    procedure A090106Execute(Sender: TObject);
    procedure A0702Execute(Sender: TObject);
    procedure A0703Execute(Sender: TObject);
    procedure A090107Execute(Sender: TObject);
    procedure A090108Execute(Sender: TObject);
    procedure A090109Execute(Sender: TObject);
    procedure A070201Execute(Sender: TObject);
    procedure A070203Execute(Sender: TObject);
    procedure A070204Execute(Sender: TObject);
    procedure A070205Execute(Sender: TObject);
    procedure A070206Execute(Sender: TObject);
    procedure A0805Execute(Sender: TObject);
    procedure A080501Execute(Sender: TObject);
    procedure A080503Execute(Sender: TObject);
    procedure A080504Execute(Sender: TObject);
    procedure A080505Execute(Sender: TObject);
    procedure A080506Execute(Sender: TObject);
    procedure A1001Execute(Sender: TObject);
    procedure A090110Execute(Sender: TObject);
    procedure A1002Execute(Sender: TObject);
    procedure A0806Execute(Sender: TObject);
    procedure A080606Execute(Sender: TObject);
    procedure A080605Execute(Sender: TObject);
    procedure A080604Execute(Sender: TObject);
    procedure A080603Execute(Sender: TObject);
    procedure A080601Execute(Sender: TObject);
    procedure A0302Execute(Sender: TObject);
    procedure A0303Execute(Sender: TObject);
    procedure A030201Execute(Sender: TObject);
    procedure A030202Execute(Sender: TObject);
    procedure A0304Execute(Sender: TObject);
    procedure A0305Execute(Sender: TObject);
    procedure A0306Execute(Sender: TObject);
    procedure A0807Execute(Sender: TObject);
    procedure A080701Execute(Sender: TObject);
    procedure A080703Execute(Sender: TObject);
    procedure A080704Execute(Sender: TObject);
    procedure A080705Execute(Sender: TObject);
    procedure A080706Execute(Sender: TObject);
    procedure A0808Execute(Sender: TObject);
    procedure A080801Execute(Sender: TObject);
    procedure A080803Execute(Sender: TObject);
    procedure A080804Execute(Sender: TObject);
    procedure A080805Execute(Sender: TObject);
    procedure A080806Execute(Sender: TObject);
    procedure A0902Execute(Sender: TObject);
    procedure A0307Execute(Sender: TObject);
    procedure A0308Execute(Sender: TObject);
    procedure A0809Execute(Sender: TObject);
    procedure A080901Execute(Sender: TObject);
    procedure A080903Execute(Sender: TObject);
    procedure A080904Execute(Sender: TObject);
    procedure A080905Execute(Sender: TObject);
    procedure A080906Execute(Sender: TObject);
    procedure A0810Execute(Sender: TObject);
    procedure A081001Execute(Sender: TObject);
    procedure A081003Execute(Sender: TObject);
    procedure A081004Execute(Sender: TObject);
    procedure A081005Execute(Sender: TObject);
    procedure A081006Execute(Sender: TObject);
    procedure A0903Execute(Sender: TObject);
    procedure A090301Execute(Sender: TObject);
    procedure A090303Execute(Sender: TObject);
    procedure A090304Execute(Sender: TObject);
    procedure A090305Execute(Sender: TObject);
    procedure A090306Execute(Sender: TObject);
    procedure A0309Execute(Sender: TObject);
    procedure A0811Execute(Sender: TObject);
    procedure A081101Execute(Sender: TObject);
    procedure A081103Execute(Sender: TObject);
    procedure A081104Execute(Sender: TObject);
    procedure A081105Execute(Sender: TObject);
    procedure A081106Execute(Sender: TObject);
    procedure A0904Execute(Sender: TObject);
    procedure A090401Execute(Sender: TObject);
    procedure A090403Execute(Sender: TObject);
    procedure A090404Execute(Sender: TObject);
    procedure A090405Execute(Sender: TObject);
    procedure A090406Execute(Sender: TObject);
    procedure A0310Execute(Sender: TObject);
    procedure A031001Execute(Sender: TObject);
    procedure A031002Execute(Sender: TObject);
    procedure A0311Execute(Sender: TObject);
    procedure A0704Execute(Sender: TObject);
    procedure A070401Execute(Sender: TObject);
    procedure A070403Execute(Sender: TObject);
    procedure A070404Execute(Sender: TObject);
    procedure A070405Execute(Sender: TObject);
    procedure A070406Execute(Sender: TObject);
    procedure A0812Execute(Sender: TObject);
    procedure A081201Execute(Sender: TObject);
    procedure A081203Execute(Sender: TObject);
    procedure A081204Execute(Sender: TObject);
    procedure A081205Execute(Sender: TObject);
    procedure A081206Execute(Sender: TObject);
    procedure A0312Execute(Sender: TObject);
    procedure A0705Execute(Sender: TObject);
    procedure A070501Execute(Sender: TObject);
    procedure A070503Execute(Sender: TObject);
    procedure A070504Execute(Sender: TObject);
    procedure A070505Execute(Sender: TObject);
    procedure A070506Execute(Sender: TObject);
    procedure A0905Execute(Sender: TObject);
    procedure A090501Execute(Sender: TObject);
    procedure A090503Execute(Sender: TObject);
    procedure A090504Execute(Sender: TObject);
    procedure A090505Execute(Sender: TObject);
    procedure A090506Execute(Sender: TObject);
    procedure A081301Execute(Sender: TObject);
    procedure A0813Execute(Sender: TObject);
    procedure A081303Execute(Sender: TObject);
    procedure A081304Execute(Sender: TObject);
    procedure A081305Execute(Sender: TObject);
    procedure A081306Execute(Sender: TObject);
    procedure A0906Execute(Sender: TObject);
    procedure A090601Execute(Sender: TObject);
    procedure A090603Execute(Sender: TObject);
    procedure A090604Execute(Sender: TObject);
    procedure A090605Execute(Sender: TObject);
    procedure A090606Execute(Sender: TObject);
  private
    { Private declarations }
  public
    flag_cancela : Boolean;
    cWhereFiltro, cTabFiltro, sqlVisitas, sqlNAT : String;
    Empresa : integer;
    Usuario, status, aplicacao, TipoMov, Tabdados, representante : string;
    GridAtual : TDbGridEh;      // Grid de memoria para ser alterada a ordem das colunas
    GridAtualj : TDbGrid;      // Grid de memoria para ser alterada a ordem das colunas
    GridAtualNormal : TDbGrid; // Grid de memoria para ser alterada a ordem das colunas
    VisaoPadrao : integer;
    FClientInstance,FPrevClientProc : TFarProc; //Variáveis utilizadas para 'pintar' na tela de fundo do sistema determinada Imagem
    versao_aplicativo, versao_intermediaria, AliasName : string;
    idmovdest, Filial, fora, idmov : INTEGER;
    SQLO : string;
    lSQLBuilder: TdaSQLBuilder;
    lSQL : TdaSQL;
    lAutoSearchField: TppAutoSearchField;
    flag_relatorio, flag_verRel, flag_parametros, flag_collaps : boolean;
    qtde_campos, indice_campo, ajusta : integer;
    Campos, Valores, TiposCampos : Array[0..100] of String;
    flag_comp, flag_comp_enter, flag_normal : boolean;
    cNomeRelGeral : string;
    folder_idGeral : integer;
    Formato, Formato2, Formato3 : integer;
    LastNode : TTreeNode;
    codrprGeral, LinhaDigitavel, codcfo : string;
    nomeForm : TForm;
    entra : integer;
    horaini, horafim : TTime;
    flagtodos, flagbonificacao, flagrestricao, flagprecomenor, flagprecomaior: boolean;
    relColigada : Integer;
    relRepres : String;
    relDataI, relDataF : TDateTime;

    { Public declarations }
  end;

var
  fMain: TfMain;

implementation

uses uDM, uSelecaoEmpresa, uSeleciona, uFuncCustom, uVisaoAcesso,
  uVisaoPerfil, uVisaoUsuario, myRapFuncs, uParametrosRelatorio, uAlterarSenha,
  uParametrosGerais, uVisaoFuncao, uVisaoColaborador, uVisaoCliente,
  uVisaoFilial, uVisaoGerente, uVisaoRat, uVisaoContaCaixa,
  uCadastroVigenciaRat, uVisaoProduto, uConsultaHoras, uEvolucaoHoras,
  uVisaoTabelaComissao, uRelatorioDespesas, uRelatorioComissao,
  uRelatorioRat, uEvolucaoKm, uRelatorioRepasse, uVisaoPlanoContas,
  uVisaoTipoDocumento, uFiltroFilial, uRelatorioPosicaoProjeto,
  uVisaoFaturamento, uVisaoCondicaoPagto, uVisaoPrazoEntrega,
  uVisaoProposta, uVisaoDRE, uVisaoCustoAdministrativo, uVisaoVisita,
  uRelatorioDespesasComercial, uVisaoAgenda, uVisaoFeriado, uVisaoContato,
  uVisaoConsultaContato, uVisaoTipoVisita, uVisaoEnvioMalaDireta,
  uVisaoHabilidade, uVisaoForecast;

{$R *.dfm}

procedure TfMain.Sair1Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfMain.MudaCor;
begin
  Exit;
  
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT APMENU FROM CRMUSUARIO ' );
  DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
  DM.QAux.Open;
  try
    case DM.QAux.FieldByName('APMENU').Value of
    0: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2003Blue;
        AdvToolBarOfficeStyler1.Style := bsOffice2003Blue;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2003Blue1;
    end;
    1: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2003Classic;
        AdvToolBarOfficeStyler1.Style := bsOffice2003Classic;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2003Classic1;
    end;
    2: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2003Olive;
        AdvToolBarOfficeStyler1.Style := bsOffice2003Olive;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2003Olive1;
    end;
    3: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2003Silver;
        AdvToolBarOfficeStyler1.Style := bsOffice2003Silver;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2003Silver1;
    end;
    4: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2007Luna;
        AdvToolBarOfficeStyler1.Style := bsOffice2007Luna;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2007Luna1;
    end;
    5: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2007Obsidian;
        AdvToolBarOfficeStyler1.Style := bsOffice2007Obsidian;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2007Obsidian1;
    end;
    6: begin
        AdvPreviewMenuOfficeStyler1.Style := psOffice2007Silver;
        AdvToolBarOfficeStyler1.Style := bsOffice2007Silver;
        AdvOfficeStatusBarOfficeStyler2.Style := psOffice2007Silver1;
    end;
    7: begin
        AdvPreviewMenuOfficeStyler1.Style := psOfficeXP;
        AdvToolBarOfficeStyler1.Style := bsOfficeXP;
        AdvOfficeStatusBarOfficeStyler2.Style := psWindowsXP1;
    end;
    8: begin
        AdvPreviewMenuOfficeStyler1.Style := psWhidbeyStyle;
        AdvToolBarOfficeStyler1.Style := bsWhidbeyStyle;
        AdvOfficeStatusBarOfficeStyler2.Style := psWhidbey1;
    end;
    9: begin
        AdvPreviewMenuOfficeStyler1.Style := psWindowsXP;
        AdvToolBarOfficeStyler1.Style := bsWindowsXP;
        AdvOfficeStatusBarOfficeStyler2.Style := psWindowsXP1;
    end;
   end;
  except
    AdvPreviewMenuOfficeStyler1.Style := psOfficeXP;
    AdvToolBarOfficeStyler1.Style := bsOfficeXP;
    AdvOfficeStatusBarOfficeStyler2.Style := psWindowsXP1;
  end;
end;


procedure TfMain.Timer1Timer(Sender: TObject);
begin
  stb.Panels[1].Text := usuario;

  stb.Panels[3].Text := FormatDateTime('ddd, dd/mm/yy hh:mm:ss', now);

  If GetKeyState(VK_NUMLOCK) = 1 Then
     status := 'Num lock: ON'
  Else
     status := 'Num lock: OFF';

  If GetKeyState(VK_CAPITAL) = 1 Then
     status := status + '  ' + 'Caps lock: ON'
  Else
     status := status + '  ' + 'Caps lock: OFF';

  Stb.Panels[2].Text := status;

  if ajusta <> 1 then
  begin
    AjustatelaMain;
    ajusta := 1;
  end;

  if IsIconic(Application.Handle) then
     ajusta := 0;
end;

procedure TfMain.SelecionaEmpresa1Click(Sender: TObject);
begin
  Application.CreateForm(TfSelecaoEmpresa, fSelecaoEmpresa);
  fSelecaoEmpresa.ShowModal;
end;

procedure TfMain.AdicionaMenu( Sender : TObject );
var
  NewItem: TMenuItem;
  i : Integer;
begin
  for  I := 0 to pmJanela.Items.Count - 1 do
     pmJanela.Items[i].Checked := False;

  NewItem := TMenuItem.Create(Self);
  NewItem.Caption := TForm( Sender ).Caption;
  NewItem.Name    := 'mnu'+TForm( Sender ).Name;
  NewItem.OnClick := ShowFormMenu;
  NewItem.Checked := True;

  pmJanela.Items.Add(NewItem);
end;

procedure TfMain.ShowFormMenu( Sender : TObject );
var
  I : integer;
  cName : String;
begin
  for  I := 0 to pmJanela.Items.Count - 1 do
    pmJanela.Items[i].Checked := False;

  for  I := 0 to Screen.FormCount-1 do
  begin
    cName := Copy( TMenuItem( Sender ).Name, 4, 50 );
    if Screen.Forms[I].Name = cName then
    begin
       TMenuItem( Sender ).Checked := True;
       Screen.Forms[I].Show;
    end;
  end;
end;

procedure TfMain.DeletaMenu( Sender : TObject );
var
  I : integer;
  cName : String;
begin
try
  for  I := 0 to pmJanela.Items.Count - 1 do
  begin
    cName := 'mnu'+TForm( Sender ).Name;
    if pmJanela.Items[i].Name = cName then
    begin
       pmJanela.Items[i].Destroy;
       break;
    end;
  end;
except
end;

end;

procedure TfMain.FechaTodas1Click(Sender: TObject);
var
  I : integer;
begin
  for  I := 0 to Screen.FormCount-1 do
    if Screen.Forms[I].Name <> 'fMain' then
       Screen.Forms[I].Close;
end;

procedure TfMain.FechaTodas(Sender: TObject);
var
  I : integer;
begin
  for  I := 0 to Screen.FormCount-1 do
    if Screen.Forms[I].Name <> 'fMain' then
       Screen.Forms[I].Close;
end;

procedure TfMain.A0101Execute(Sender: TObject);
begin
  FechaTodas( sender );
  Application.CreateForm( TfSelecaoEmpresa, fSelecaoEmpresa);
  fSelecaoEmpresa.ShowModal;
end;

procedure TfMain.A0102Execute(Sender: TObject);
begin
  FechaTodas( sender );
  DeletaUsuarios( sender );
  Application.CreateForm( TfSeleciona, fSeleciona );
  fSeleciona.ShowModal;
end;

procedure TfMain.A0103Execute(Sender: TObject);
begin
  FechaTodas1Click(Sender);
  Self.Close;
end;

procedure TfMain.A0301Execute(Sender: TObject);
begin
  ppDataDictionary1.BuilderSettings.DatabaseName := DM.virux.DatabaseName;

  ppReportExplorer1.ItemOptions := [];
  if A030101.Enabled then
     ppReportExplorer1.ItemOptions := ppReportExplorer1.ItemOptions + [ ioAllowNew ];
  if A030102.Enabled then
     ppReportExplorer1.ItemOptions := ppReportExplorer1.ItemOptions + [ ioAllowDesign ];
  if A030103.Enabled then
     ppReportExplorer1.ItemOptions := ppReportExplorer1.ItemOptions + [ ioAllowDelete ];
  if A030104.Enabled then
     ppReportExplorer1.ItemOptions := ppReportExplorer1.ItemOptions + [ ioAllowRename ];
  if A030105.Enabled then
     ppReportExplorer1.ItemOptions := ppReportExplorer1.ItemOptions + [ ioAllowMove ];

  ppReportExplorer1.FolderOptions := [];
  if A030106.Enabled then
     ppReportExplorer1.FolderOptions := ppReportExplorer1.FolderOptions + [ foAllowNew ];
  if A030107.Enabled then
     ppReportExplorer1.FolderOptions := ppReportExplorer1.FolderOptions + [ foAllowDelete ];
  if A030108.Enabled then
     ppReportExplorer1.FolderOptions := ppReportExplorer1.FolderOptions + [ foAllowRename ];
  if A030109.Enabled then
     ppReportExplorer1.FolderOptions := ppReportExplorer1.FolderOptions + [ foAllowMove ];

  ppReport1.AllowPrintToFile := true;
  ppReport1.AllowPrintToArchive := true;
  ppReportExplorer1.FormIcon := Application.Icon;
  ppReport1.Icon             := Application.Icon;
  ppDesigner1.Icon           := Application.Icon;

  ppReportExplorer1.Show;
end;

procedure TfMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DeletaUsuarios( sender );
   DM.virux.Connected := False;
end;

procedure TfMain.DeletaUsuarios(Sender: TObject);
var qDeleta : TQuery;
    x,y :string;
begin
  x:= getcomputer;
  y:= aplicacao;

  qDeleta := TQuery.Create( nil );
  qDeleta.Close;
  qDeleta.DatabaseName := DM.virux.DatabaseName;
  qDeleta.SQL.Clear;
  qDeleta.SQL.Add( 'DELETE SYSLOGIN WHERE COMPUTERNAME = ' + quotedstr( x ) + '   AND CODSISTEMA = ' + quotedstr( y ) );
  
  try
     qDeleta.ExecSQL;
  except
  end;

  qDeleta.Free;
end;

procedure TfMain.Esconde_Barra_Tarefa(EstadoBarra:  Boolean);
var wndHandle :  THandle;
    wndClass :  array[0..50] of Char;
begin
    StrPCopy(@wndClass[0],'Shell_TrayWnd');
    wndHandle :=  FindWindow(@wndClass[0], nil);
    If  EstadoBarra=True Then
        ShowWindow(wndHandle, SW_RESTORE)
    Else
        ShowWindow(wndHandle, SW_HIDE);
end;

procedure TfMain.MudaFonteTiraGrifado(query : TQuery; form : TForm);
var i : integer;
begin
   if query.State in [dsEdit, dsInsert] then
   begin
    //DBEdit
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBEdit then
        begin
        TDBEdit(form.Components[i]).Font.Style := [];
        end;

     //DBMemo
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBMemo then
        begin
        TDBMemo(form.Components[i]).Font.Style := [];
        end;

     //RXLookUpComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TRxDBLookupCombo then
        begin
        TRxDBLookupCombo(form.Components[i]).Font.Style := [];
        end;

     //TDBRadioGroup
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBRadioGroup then
        begin
        TDBRadioGroup(form.Components[i]).Font.Style := [];
        end;

     //TDBText
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBText then
        begin
        TDBText(form.Components[i]).Font.Style := [];
        end;

     //TDBCheckBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBCheckBox then
        begin
        TDBCheckBox(form.Components[i]).Font.Style := [];
        end;

     //TRxDBComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TRxDBComboBox then
        begin
        TRxDBComboBox(form.Components[i]).Font.Style := [];
        end;

     //TJvDBComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBComboBox then
        begin
        TJvDBComboBox(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TjvdbDateEdit
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBDateEdit then
        begin
        TJvDBDateEdit(form.Components[i]).Font.Style := [];
        end;

     //TJvDBLookupCombo
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBLookupCombo then
        begin
        TJvDBLookupCombo(form.Components[i]).Font.Style := [];
        end;
    end;
end;


procedure TfMain.MudaFonteGrifa(query : TQuery; form : TForm);
var i : integer;
begin
   if query.State in [dsEdit, dsInsert] then
   begin
     //DBEdit
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBEdit then
        begin
        TDBEdit(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //DBMemo
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBMemo then
        begin
        TDBMemo(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //RXLookUpComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TRxDBLookupCombo then
        begin
        TRxDBLookupCombo(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TDBRadioGroup
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBRadioGroup then
        begin
        TDBRadioGroup(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TDBText
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBText then
        begin
        TDBText(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TDBCheckBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TDBCheckBox then
        begin
        TDBCheckBox(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TRxDBComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TRxDBComboBox then
        begin
        TRxDBComboBox(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TJvDBComboBox
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBComboBox then
        begin
        TJvDBComboBox(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TjvdbDateEdit
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBDateEdit then
        begin
        TJvDBDateEdit(form.Components[i]).Font.Style := [fsUnderline];
        end;

     //TJvDBLookupCombo
     for i := 0 to form.ComponentCount -1 do
        if form.Components[i] is TJvDBLookupCombo then
        begin
        TJvDBLookupCombo(form.Components[i]).Font.Style := [fsUnderline];
        end;
   end;
end;

procedure TfMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (Abs(GetKeyState(VK_SHIFT)) <> 127) and (Abs(GetKeyState(VK_SHIFT)) <> 128) then
    IF Application.MessageBox('Aviso: Deseja realmente sair do CRMi ?','CRMi', mb_YesNo +MB_ICONQUESTION)= idYes then
    begin
      FechaTodas2Click(self);
      Release;
    end
    else
      CanClose := false;
end;

procedure TfMain.ClientWndProc(var Message: TMessage);
var
  Dc : hDC;
  Row : Integer;
  Col : Integer;
begin
  try
  begin
  with Message do
    case Msg of
      WM_ERASEBKGND:
      begin
        Dc := TWMEraseBkGnd(Message).Dc;
        for Row := 0 to ClientHeight div ImageFundo.Picture.Height do
          for Col := 0 to ClientWidth div ImageFundo.Picture.Width do
            BitBlt(Dc,
               Col * ImageFundo.Picture.Width,
               Row * ImageFundo.Picture.Height,
               ImageFundo.Picture.Width,
               ImageFundo.Picture.Height,
               ImageFundo.Picture.Bitmap.Canvas.Handle,
               0,
               0,
               SRCCOPY);
          Result := 1;
      end;
      else
        Result := CallWindowProc(FPrevClientProc,
                                 ClientHandle,
                                 Msg,
                                 wParam,
                                 lParam);
  end;
  end
  Except
  end;
end;

procedure TfMain.FormShow(Sender: TObject);
begin
  aplicacao := 'R';

  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    Stb.Panels[0].Width := 890;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end
  else If (Screen.Width = 1280) and (Screen.Height = 1024) then
  begin
    Stb.Panels[0].Width := 890;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end
  Else If (Screen.Width = 1152) and (Screen.Height = 864) then
  begin
    Stb.Panels[0].Width := 780;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end
  Else If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    Stb.Panels[0].Width := 660;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end

  Else If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    Stb.Panels[0].Width := 1070;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end

  Else If (Screen.Width = 800) and (Screen.Height = 600) then
  begin
    Stb.Panels[0].Width := 440;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end
  Else If (Screen.Width = 1366) and (Screen.Height = 768) then
  begin
    Stb.Panels[0].Width := 980;
    Stb.Panels[1].Width := 85;
    Stb.Panels[2].Width := 155;
    stb.Panels[0].Text := 'CRM Intelligence Services';
  end;
  ImageFundo.Align := alClient;
  try
//    Image1.Picture.LoadFromFile(ExtractFilePath(Application.ExeName) + 'logo.bmp');
  except
  end;
  //aplica bitmap como Wallpaper ao form MDI
{  FClientInstance := MakeObjectInstance(ClientWndProc);
  FPrevClientProc := Pointer(GetWindowLong(ClientHandle, GWL_WNDPROC));
  SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FClientInstance));
 }
  Application.OnHint := DisplayHint;

  versao_aplicativo := '1.01.13';
  versao_intermediaria := ' A';

  Caption := 'CRMi Versão ' + versao_aplicativo + versao_intermediaria;

  AdvToolBarPager1.Caption.Caption := 'CRMi Versão ' + versao_aplicativo + versao_intermediaria;

  Application.HelpFile := ExtractFilePath(Application.ExeName) + 'HELP\HELPCRM.HLP';
end;

procedure TfMain.ActionToolBar1DblClick(Sender: TObject);
begin
//  Custon.Show;
end;

procedure TfMain.CustonClose(Sender: TObject);
begin
  try
//    ActionM.SaveToFile(Usuario + 'CRM.tcf');
  except
  end;
end;

procedure TfMain.DisplayHint(Sender: TObject);
begin
  stb.Panels[0].Text := Application.Hint;
end;

procedure TfMain.Acesso1Click(Sender: TObject);
begin
  if fVisaoAcessos = nil then
  begin
    Application.CreateForm( TfVisaoAcessos, fVisaoAcessos);
    AdicionaMenu( fVisaoAcessos );
    fVisaoAcessos.Show;
  end
  else
    fVisaoAcessos.Show;
end;

procedure TfMain.A0201Execute(Sender: TObject);
begin
  if fVisaoAcessos = nil then
  begin
    Application.CreateForm( TfVisaoAcessos, fVisaoAcessos);
    AdicionaMenu( fVisaoAcessos );
    fVisaoAcessos.Show;
  end
  else
    fVisaoAcessos.Show;
end;

procedure TfMain.A0202Execute(Sender: TObject);
begin
  if fVisaoPerfil = nil then
  begin
    Application.CreateForm( TfVisaoPerfil, fVisaoPerfil);
    AdicionaMenu( fVisaoPerfil );
    fVisaoPerfil.Show;
  end
  else
    fVisaoPerfil.Show;
end;

procedure TfMain.A0203Execute(Sender: TObject);
begin
  if fVisaoUsuarios = nil then
  begin
    Application.CreateForm( TfVisaoUsuarios, fVisaoUsuarios);
    AdicionaMenu( fVisaoUsuarios );
    fVisaoUsuarios.Show;
  end
  else
    fVisaoUsuarios.Show;
end;

procedure TfMain.GeraRelatorioComParametro;
var i : integer;
    SQLM : string;
begin
  SQLM := lSQL.MagicSQLText.Text;

  for i := 0 to qtde_campos do
  begin
    if TiposCampos[i] = '''00''' then
       SQLM := StringReplace(SQLM, 'SET ' + Campos[i] + ' = ' + TiposCampos[i], 'SET ' + Campos[i] + ' = ' + Valores[i], [rfReplaceAll, rfIgnoreCase] )
    else
    if TiposCampos[i] = '''00.0''' then
       SQLM := StringReplace(SQLM, 'SET ' + Campos[i] + ' = ' + TiposCampos[i], 'SET ' + Campos[i] + ' = ' + StringReplace (Valores[i], ',', '.', [rfReplaceAll, rfIgnoreCase]) , [rfReplaceAll, rfIgnoreCase] )

    else
       SQLM := StringReplace(SQLM, 'SET ' + Campos[i] + ' = ' + TiposCampos[i], 'SET ' + Campos[i] + ' = ' + QuotedStr(Valores[i]), [rfReplaceAll, rfIgnoreCase] )
  end;

  //ShowMessage(SQLM);
  lSQL.EditSQLAsText := true;

  lSQL.MagicSQLText.Text := SQLM;

  lSQL.MagicSQLText.SaveToFile(ExtractFilePath(Application.ExeName) + 'selectrel.sql');

//  MontaParam(SQLO);
end;

procedure TfMain.MontaParam(SQL : String);
var Tabelas, sqlaux, par, tipopar : string;
    i : integer;
begin
   lSQLBuilder := TdaSQLBuilder.Create(ppReport1.DataPipeline);

   sqlaux := sql;

   Tabelas := copy(SQL,pos('FROM',SQL)+5,pos('WHERE',SQL) - pos('FROM',SQL)-6);
   While Trim(Tabelas) <> '' do
   begin
     If pos(',',Tabelas) = 0 then
     begin
       lSQLBuilder.SelectTables.Add(Trim(Tabelas));
       //lSQLBuilder.SelectFields.AddAllFields;
       Tabelas := ''
     end
     Else
     begin
       lSQLBuilder.SelectTables.Add(Trim(copy(Tabelas,1,pos(',',Tabelas)-1)));
       //lSQLBuilder.SelectFields.AddAllFields;
       Tabelas := Trim(copy(Tabelas,pos(',',Tabelas)+1,10000));
     end;
   end;

   i := 0;
   while pos('SET ', sqlaux) > 0 do
   begin
      par := trim(copy(sqlaux, pos('SET ',sqlaux) + 4, pos(' = ',sqlaux) - pos('SET ',sqlaux) - 4 ) ) ;
      tipopar := trim(copy(sqlaux, pos(' = ',sqlaux) + 3, pos(' --',sqlaux) - pos(' = ',sqlaux) - 3 ) ) ;
      sqlaux := Trim(copy(sqlaux, pos(' --',sqlaux) + 3, 100000));//pos('AND',Condicao) + 4, 100000));
      Campos[i] := par;
      TiposCampos[i] := tipopar;
      i := i + 1;
   end;

   if i > 0 then
   begin
     Application.CreateForm( TfParametrosRelatorio, fParametrosRelatorio );
     fParametrosRelatorio.qtde := i;
     qtde_campos := i;
     fParametrosRelatorio.ShowModal;

     if not flag_relatorio then
     begin
        flag_relatorio := true;
        exit;
     end;
     lSQLBuilder.Free;
     GeraRelatorioComParametro;
   end;
end;
                                                                     
procedure TfMain.ppReport1InitializeParameters(Sender: TObject;
  var aCancel: Boolean);
begin
  try
  begin
    GetSQLObject(ppReport1, lSQL);
    SQLO := lSQL.MagicSQLText.Text;
    MontaParam(SQLO);
  end
  except
    exit;
  end;
end;

procedure TfMain.A020101Execute(Sender: TObject);
begin
  IF fVisaoAcessos <> nil then
     fVisaoAcessos.sbNovoClick( sender );
end;

procedure TfMain.A020103Execute(Sender: TObject);
begin
  IF fVisaoAcessos <> nil then
     fVisaoAcessos.sbExcluirClick( sender );
end;

procedure TfMain.A020104Execute(Sender: TObject);
begin
  IF fVisaoAcessos <> nil then
     fVisaoAcessos.sbEditarClick( sender );
end;

procedure TfMain.A020105Execute(Sender: TObject);
begin
    IF fVisaoAcessos <> nil then
     fVisaoAcessos.sbAtualizarClick( sender );
end;

procedure TfMain.A020106Execute(Sender: TObject);
begin
  IF fVisaoAcessos <> nil then
     fVisaoAcessos.sbAlteraColunaClick( sender );
end;

procedure TfMain.A020201Execute(Sender: TObject);
begin
  IF fVisaoPerfil <> nil then
     fVisaoPerfil.sbNovoClick( sender );
end;

procedure TfMain.A020203Execute(Sender: TObject);
begin
  IF fVisaoPerfil <> nil then
     fVisaoPerfil.sbExcluirClick( sender );
end;

procedure TfMain.A020204Execute(Sender: TObject);
begin
  IF fVisaoPerfil <> nil then
     fVisaoPerfil.sbEditarClick( sender );
end;

procedure TfMain.A020205Execute(Sender: TObject);
begin
  IF fVisaoPerfil <> nil then
     fVisaoPerfil.sbAtualizarClick( sender );
end;

procedure TfMain.A020206Execute(Sender: TObject);
begin
  IF fVisaoPerfil <> nil then
     fVisaoPerfil.sbAlteraColunaClick( sender );
end;

procedure TfMain.A020301Execute(Sender: TObject);
begin
  IF fVisaoUsuarios <> nil then
     fVisaoUsuarios.sbNovoClick( sender );
end;

procedure TfMain.A020303Execute(Sender: TObject);
begin
  IF fVisaoUsuarios <> nil then
     fVisaoUsuarios.sbExcluirClick( sender );
end;

procedure TfMain.A020304Execute(Sender: TObject);
begin
  IF fVisaoUsuarios <> nil then
     fVisaoUsuarios.sbEditarClick( sender );
end;

procedure TfMain.A020305Execute(Sender: TObject);
begin
  IF fVisaoUsuarios <> nil then
     fVisaoUsuarios.sbAtualizarClick( sender );
end;

procedure TfMain.A020306Execute(Sender: TObject);
begin
  IF fVisaoUsuarios <> nil then
     fVisaoUsuarios.sbAlteraColunaClick( sender );
end;

procedure TfMain.A0501Execute(Sender: TObject);
begin
  ShellExecute(Handle, 'OPEN', 'calc.exe', nil, nil, sw_shownormal);
end;

procedure TfMain.A0104Execute(Sender: TObject);
begin
  Application.CreateForm( TfAlteraSenha, fAlteraSenha );
  fAlteraSenha.ShowModal;
end;

procedure TfMain.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Contedo1Click( sender );
end;

procedure TfMain.Contedo1Click(Sender: TObject);
begin
  Application.HelpJump(HelpBemVindo);
end;

procedure TfMain.A0401Execute(Sender: TObject);
begin
  if fParametrosGerais = nil then
  begin
    Application.CreateForm( TfParametrosGerais, fParametrosGerais );
    AdicionaMenu( fParametrosGerais );
    fParametrosGerais.Show;
  end
  else
    fParametrosGerais.Show;
end;

procedure TfMain.Cascata1Click(Sender: TObject);
begin
  Cascade;
end;

procedure TfMain.Vertical1Click(Sender: TObject);
begin
 TileMode := tbVertical;
 Tile;
end;

procedure TfMain.Horizon1Click(Sender: TObject);
begin
  TileMode := tbHorizontal;
  Tile;
end;

procedure TfMain.Execute(F: String);
var r: String;
begin
  if F = '' then r:= '[F00866] O Arquivo Especificado não existe.'
  else
  begin
      case ShellExecute(Handle, '', PChar(F), nil, nil, SW_SHOWNOACTIVATE) of
      ERROR_FILE_NOT_FOUND: r := '[000851] O Arquivo Especificado não existe.';
      ERROR_PATH_NOT_FOUND: r := '[000852] Caminho Inválido.';
      SE_ERR_ACCESSDENIED: r := '[000853] Win 95 : Acesso negado';
      SE_ERR_DDEBUSY: r := '[000854] A transação DDE não pôde ser finalizada por que há outras em andamento.';
      SE_ERR_DDEFAIL: r := '[000855] A transação DDE falhou.';
      SE_ERR_DDETIMEOUT: r := '[000856] DDE Time-Out';
      SE_ERR_DLLNOTFOUND: r := '[000857] Win 95 : DLL não existe.';
      SE_ERR_NOASSOC: r := '[000858] Não há Aplicação associada com a Extensão do arquivo especificado.';
      SE_ERR_SHARE: r := '[000859] O arquivo está sendo utilizado.';
      else
      Exit;
  end;
  end;

  ShowMessage(r);
  If r = '[000858] Não há Aplicação associada com a Extensão do arquivo especificado.' then
     ShellOpenAs(F);
end;

procedure TfMain.AdvToolBarPager1DblClick(Sender: TObject);
begin
  IF AdvToolBarPager1.Expanded then
  begin
     AdvToolBarPager1.Collaps;
     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' UPDATE CRMUSUARIO SET ESCONDEMENU = 1 ' );
     DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
     DM.QAux.ExecSQL;
  end
  else
  begin
     AdvToolBarPager1.Expand;
     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' UPDATE CRMUSUARIO SET ESCONDEMENU = 0 ' );
     DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
     DM.QAux.ExecSQL;
  end;

  try
    AjustaTela( nomeForm );
  except
  end;
end;

procedure TfMain.AdvToolBarPager1Collaps(Sender: TObject);
begin
 flag_collaps := true;
end;

procedure TfMain.AdvToolBarPager1Expand(Sender: TObject);
begin
 flag_collaps := false;
end;

procedure TfMain.Cascata2Click(Sender: TObject);
begin
  Cascade;
end;

procedure TfMain.FechaTodas2Click(Sender: TObject);
var
  I : integer;
begin
  for  I := 0 to Screen.FormCount-1 do
    if Screen.Forms[I].Name <> 'fMain' then
       Screen.Forms[I].Close;
end;

procedure TfMain.Horizontal1Click(Sender: TObject);
begin
 TileMode := tbHorizontal;
 Tile;
end;

procedure TfMain.Vertical2Click(Sender: TObject);
begin
 TileMode := tbVertical;
 Tile;
end;

procedure TfMain.Office2003Azul1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=0 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2003Classico1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=1 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2003Verde1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=2 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2003Cinza1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=3 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2007Azul1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=4 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2007Preto1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=5 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.Office2007Prata1Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=6 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.WindowsXP11Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=7 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.WindowsXP21Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=8 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.WindowsXP31Click(Sender: TObject);
begin
  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add(' UPDATE CRMUSUARIO SET APMENU=9 WHERE CODUSUARIO= ' + QuotedStr( fMain.Usuario ) );
  dm.QAux.ExecSQL;

  MudaCor;
end;

procedure TfMain.AdvToolBarPager1MaxButtonClick(Sender: TObject);
begin
  if not ( WindowState = wsMaximized ) then
  begin
    WindowState := wsMaximized;
    AjustatelaMain;
  end
  else
     WindowState := wsNormal;
end;

procedure TfMain.FormCreate(Sender: TObject);
begin
  AdvToolBarPager1.ActivePage := AdvPage4;

  fmain.entra := 1;
end;

procedure TfMain.A0701Execute(Sender: TObject);
begin
  if fVisaoFuncao = nil then
  begin
    Application.CreateForm( TfVisaoFuncao, fVisaoFuncao );
    AdicionaMenu( fVisaoFuncao );
  end
  else
    fVisaoFuncao.Show;
end;

procedure TfMain.A070101Execute(Sender: TObject);
begin
  if fVisaoFuncao <> nil then
    fVisaoFuncao.sbNovoClick(Nil);
end;

procedure TfMain.A070103Execute(Sender: TObject);
begin
  if fVisaoFuncao <> nil then
    fVisaoFuncao.sbExcluirClick(Nil);
end;

procedure TfMain.A070104Execute(Sender: TObject);
begin
  if fVisaoFuncao <> nil then
    fVisaoFuncao.sbEditarClick(Nil);
end;

procedure TfMain.A070105Execute(Sender: TObject);
begin
  if fVisaoFuncao <> nil then
    fVisaoFuncao.sbAtualizarClick(Nil);
end;

procedure TfMain.A070106Execute(Sender: TObject);
begin
  if fVisaoFuncao <> nil then
    fVisaoFuncao.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0801Execute(Sender: TObject);
begin
  if fVisaoColaborador = nil then
  begin
    Application.CreateForm( TfVisaoColaborador, fVisaoColaborador );
    AdicionaMenu( fVisaoColaborador );
  end
  else
    fVisaoColaborador.Show;
end;

procedure TfMain.A080101Execute(Sender: TObject);
begin
  if fVisaoColaborador <> nil then
    fVisaoColaborador.sbNovoClick(Nil);
end;

procedure TfMain.A080103Execute(Sender: TObject);
begin
  if fVisaoColaborador <> nil then
    fVisaoColaborador.sbExcluirClick(Nil);
end;

procedure TfMain.A080104Execute(Sender: TObject);
begin
  if fVisaoColaborador <> nil then
    fVisaoColaborador.sbEditarClick(Nil);
end;

procedure TfMain.A080105Execute(Sender: TObject);
begin
  if fVisaoColaborador <> nil then
    fVisaoColaborador.sbAtualizarClick(Nil);
end;

procedure TfMain.A080106Execute(Sender: TObject);
begin
  if fVisaoColaborador <> nil then
    fVisaoColaborador.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0802Execute(Sender: TObject);
begin
  if fVisaoCliente = nil then
  begin
    Application.CreateForm( TfVisaoCliente, fVisaoCliente );
    AdicionaMenu( fVisaoCliente );
  end
  else
    fVisaoCliente.Show;
end;

procedure TfMain.A080201Execute(Sender: TObject);
begin
  if fVisaoCliente <> nil then
    fVisaoCliente.sbNovoClick(Nil);
end;

procedure TfMain.A080203Execute(Sender: TObject);
begin
  if fVisaoCliente <> nil then
    fVisaoCliente.sbExcluirClick(Nil);
end;

procedure TfMain.A080204Execute(Sender: TObject);
begin
  if fVisaoCliente <> nil then
    fVisaoCliente.sbEditarClick(Nil);
end;

procedure TfMain.A080205Execute(Sender: TObject);
begin
  if fVisaoCliente <> nil then
    fVisaoCliente.sbAtualizarClick(Nil);
end;

procedure TfMain.A080206Execute(Sender: TObject);
begin
  if fVisaoCliente <> nil then
    fVisaoCliente.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0803Execute(Sender: TObject);
begin
  if fVisaoFilial = nil then
  begin
    Application.CreateForm( TfVisaoFilial, fVisaoFilial );
    AdicionaMenu( fVisaoFilial );
  end
  else
    fVisaoFilial.Show;
end;

procedure TfMain.A080301Execute(Sender: TObject);
begin
  if fVisaoFilial <> nil then
    fVisaoFilial.sbNovoClick(Nil);
end;

procedure TfMain.A080303Execute(Sender: TObject);
begin
  if fVisaoFilial <> nil then
    fVisaoFilial.sbExcluirClick(Nil);
end;

procedure TfMain.A080304Execute(Sender: TObject);
begin
  if fVisaoFilial <> nil then
    fVisaoFilial.sbEditarClick(Nil);
end;

procedure TfMain.A080305Execute(Sender: TObject);
begin
  if fVisaoFilial <> nil then
    fVisaoFilial.sbAtualizarClick(Nil);
end;

procedure TfMain.A080306Execute(Sender: TObject);
begin
  if fVisaoFilial <> nil then
    fVisaoFilial.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0804Execute(Sender: TObject);
begin
  if fVisaoGerente = nil then
  begin
    Application.CreateForm( TfVisaoGerente, fVisaoGerente );
    AdicionaMenu( fVisaoGerente );
  end
  else
    fVisaoGerente.Show;
end;

procedure TfMain.A080401Execute(Sender: TObject);
begin
  if fVisaoGerente <> nil then
    fVisaoGerente.sbNovoClick(Nil);
end;

procedure TfMain.A080403Execute(Sender: TObject);
begin
  if fVisaoGerente <> nil then
    fVisaoGerente.sbExcluirClick(Nil);
end;

procedure TfMain.A080404Execute(Sender: TObject);
begin
  if fVisaoGerente <> nil then
    fVisaoGerente.sbEditarClick(Nil);
end;

procedure TfMain.A080405Execute(Sender: TObject);
begin
  if fVisaoGerente <> nil then
    fVisaoGerente.sbAtualizarClick(Nil);
end;

procedure TfMain.A080406Execute(Sender: TObject);
begin
  if fVisaoGerente <> nil then
    fVisaoGerente.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0901Execute(Sender: TObject);
begin
  if fVisaoRat = nil then
  begin
    Application.CreateForm( TfVisaoRat, fVisaoRat );
    AdicionaMenu( fVisaoRat );
  end
  else
    fVisaoRat.Show;
end;

procedure TfMain.A090101Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbNovoClick(Nil);
end;

procedure TfMain.A090103Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbExcluirClick(Nil);
end;

procedure TfMain.A090104Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbEditarClick(Nil);
end;

procedure TfMain.A090105Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.btPesquisarClick(Nil);
end;

procedure TfMain.A090106Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0702Execute(Sender: TObject);
begin
  if fVisaoContaCaixa = nil then
  begin
    Application.CreateForm( TfVisaoContaCaixa, fVisaoContaCaixa );
    AdicionaMenu( fVisaoContaCaixa );
  end
  else
    fVisaoContaCaixa.Show;
end;

procedure TfMain.A0703Execute(Sender: TObject);
begin
  if fCadastroVigenciaRat = nil then
  begin
    Application.CreateForm( TfCadastroVigenciaRat, fCadastroVigenciaRat );
    AdicionaMenu( fCadastroVigenciaRat );
  end
  else
    fCadastroVigenciaRat.Show;
end;

procedure TfMain.A090107Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbImprimirFaturaClick(Nil);
end;

procedure TfMain.A090108Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbImprimirRatClick(Nil);
end;

procedure TfMain.A090109Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbFaturarRatClick(Nil);
end;

procedure TfMain.A070201Execute(Sender: TObject);
begin
  if fVisaoContaCaixa <> nil then
    fVisaoContaCaixa.sbNovoClick(Nil);
end;

procedure TfMain.A070203Execute(Sender: TObject);
begin
  if fVisaoContaCaixa <> nil then
    fVisaoContaCaixa.sbExcluirClick(Nil);
end;

procedure TfMain.A070204Execute(Sender: TObject);
begin
  if fVisaoContaCaixa <> nil then
    fVisaoContaCaixa.sbEditarClick(Nil);
end;

procedure TfMain.A070205Execute(Sender: TObject);
begin
  if fVisaoContaCaixa <> nil then
    fVisaoContaCaixa.sbAtualizarClick(Nil);
end;

procedure TfMain.A070206Execute(Sender: TObject);
begin
  if fVisaoContaCaixa <> nil then
    fVisaoContaCaixa.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0805Execute(Sender: TObject);
begin
  if fVisaoProduto = nil then
  begin
    Application.CreateForm( TfVisaoProduto, fVisaoProduto );
    AdicionaMenu( fVisaoProduto );
  end
  else
    fVisaoProduto.Show;
end;

procedure TfMain.A080501Execute(Sender: TObject);
begin
  if fVisaoProduto <> nil then
    fVisaoProduto.sbNovoClick(Nil);
end;

procedure TfMain.A080503Execute(Sender: TObject);
begin
  if fVisaoProduto <> nil then
    fVisaoProduto.sbExcluirClick(Nil);
end;

procedure TfMain.A080504Execute(Sender: TObject);
begin
  if fVisaoProduto <> nil then
    fVisaoProduto.sbEditarClick(Nil);
end;

procedure TfMain.A080505Execute(Sender: TObject);
begin
  if fVisaoProduto <> nil then
    fVisaoProduto.sbAtualizarClick(Nil);
end;

procedure TfMain.A080506Execute(Sender: TObject);
begin
  if fVisaoProduto <> nil then
    fVisaoProduto.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A1001Execute(Sender: TObject);
begin
  if fConsultaHoras = nil then
  begin
    Application.CreateForm( TfConsultaHoras, fConsultaHoras );
    AdicionaMenu( fConsultaHoras );
  end
  else
    fConsultaHoras.Show;
end;

procedure TfMain.A090110Execute(Sender: TObject);
begin
  if fVisaoRat <> nil then
    fVisaoRat.sbEstornarRatClick(Nil);
end;

procedure TfMain.A1002Execute(Sender: TObject);
begin
  if fEvolucaoHoras = nil then
  begin
    Application.CreateForm( TfEvolucaoHoras, fEvolucaoHoras );
    AdicionaMenu( fEvolucaoHoras );
  end
  else
    fEvolucaoHoras.Show;
end;

procedure TfMain.A0806Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao = nil then
  begin
    Application.CreateForm( TfVisaoTabelaComissao, fVisaoTabelaComissao );
    AdicionaMenu( fVisaoTabelaComissao );
  end
  else
    fVisaoTabelaComissao.Show;
end;

procedure TfMain.A080606Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao <> nil then
    fVisaoTabelaComissao.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A080605Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao <> nil then
    fVisaoTabelaComissao.sbAtualizarClick(Nil);
end;

procedure TfMain.A080604Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao <> nil then
    fVisaoTabelaComissao.sbEditarClick(Nil);
end;

procedure TfMain.A080603Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao <> nil then
    fVisaoTabelaComissao.sbExcluirClick(Nil);
end;

procedure TfMain.A080601Execute(Sender: TObject);
begin
  if fVisaoTabelaComissao <> nil then
    fVisaoTabelaComissao.sbNovoClick(Nil);
end;

procedure TfMain.A0302Execute(Sender: TObject);
begin
  if fRelatorioDespesas = nil then
  begin
    Application.CreateForm( TfRelatorioDespesas, fRelatorioDespesas );
    AdicionaMenu( fRelatorioDespesas );
  end
  else
    fRelatorioDespesas.Show;
end;

procedure TfMain.A0303Execute(Sender: TObject);
begin
  if fRelatorioComissao = nil then
  begin
    Application.CreateForm( TfRelatorioComissao, fRelatorioComissao );
    AdicionaMenu( fRelatorioComissao );
  end
  else
    fRelatorioComissao.Show;
end;

procedure TfMain.A030201Execute(Sender: TObject);
begin
  if fRelatorioDespesas <> nil then
    fRelatorioDespesas.SelecionaEmpresa1Click(Nil);
end;

procedure TfMain.A030202Execute(Sender: TObject);
begin
  if fRelatorioDespesas <> nil then
    fRelatorioDespesas.btEnviaEmailClick(Nil);
end;

procedure TfMain.A0304Execute(Sender: TObject);
begin
  if fRelatorioRat = nil then
  begin
    Application.CreateForm( TfRelatorioRat, fRelatorioRat );
    AdicionaMenu( fRelatorioRat );
  end
  else
    fRelatorioRat.Show;
end;

procedure TfMain.A0305Execute(Sender: TObject);
begin
  if fEvolucaoKm = nil then
  begin
    Application.CreateForm( TfEvolucaoKm, fEvolucaoKm );
    AdicionaMenu( fEvolucaoKm );
  end
  else
    fEvolucaoKm.Show;
end;

procedure TfMain.A0306Execute(Sender: TObject);
begin
  if fRelatorioRepasse = nil then
  begin
    Application.CreateForm( TfRelatorioRepasse, fRelatorioRepasse );
    AdicionaMenu( fRelatorioRepasse );
  end
  else
    fRelatorioRepasse.Show;
end;

procedure TfMain.A0807Execute(Sender: TObject);
begin
  if fVisaoPlanoContas = nil then
  begin
    Application.CreateForm( TfVisaoPlanoContas, fVisaoPlanoContas );
    AdicionaMenu( fVisaoPlanoContas );
  end
  else
    fVisaoPlanoContas.Show;
end;

procedure TfMain.A080701Execute(Sender: TObject);
begin
  if fVisaoPlanoContas <> nil then
    fVisaoPlanoContas.sbNovoClick(Nil);
end;

procedure TfMain.A080703Execute(Sender: TObject);
begin
  if fVisaoPlanoContas <> nil then
    fVisaoPlanoContas.sbExcluirClick(Nil);
end;

procedure TfMain.A080704Execute(Sender: TObject);
begin
  if fVisaoPlanoContas <> nil then
    fVisaoPlanoContas.sbEditarClick(Nil);
end;

procedure TfMain.A080705Execute(Sender: TObject);
begin
  if fVisaoPlanoContas <> nil then
    fVisaoPlanoContas.sbAtualizarClick(Nil);
end;

procedure TfMain.A080706Execute(Sender: TObject);
begin
  if fVisaoPlanoContas <> nil then
    fVisaoPlanoContas.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0808Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento = nil then
  begin
    Application.CreateForm( TfVisaoTipoDocumento, fVisaoTipoDocumento );
    AdicionaMenu( fVisaoTipoDocumento );
  end
  else
    fVisaoTipoDocumento.Show;
end;

procedure TfMain.A080801Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento <> nil then
    fVisaoTipoDocumento.sbNovoClick(Nil);
end;

procedure TfMain.A080803Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento <> nil then
    fVisaoTipoDocumento.sbExcluirClick(Nil);
end;

procedure TfMain.A080804Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento <> nil then
    fVisaoTipoDocumento.sbEditarClick(Nil);
end;

procedure TfMain.A080805Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento <> nil then
    fVisaoTipoDocumento.sbAtualizarClick(Nil);
end;

procedure TfMain.A080806Execute(Sender: TObject);
begin
  if fVisaoTipoDocumento <> nil then
    fVisaoTipoDocumento.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0902Execute(Sender: TObject);
begin
  if fFiltroFilial = nil then
  begin
    Application.CreateForm( TfFiltroFilial, fFiltroFilial );
    fFiltroFilial.Modulo := 'LANCFIN';
    fFiltroFilial.ShowModal;
  end
  else
  begin
    fFiltroFilial.Modulo := 'LANCFIN';
    fFiltroFilial.ShowModal;
  end;
end;

procedure TfMain.A0307Execute(Sender: TObject);
begin
  if fRelatorioPosicaoProjeto = nil then
  begin
    Application.CreateForm( TfRelatorioPosicaoProjeto, fRelatorioPosicaoProjeto );
    AdicionaMenu( fRelatorioPosicaoProjeto );
  end
  else
    fRelatorioPosicaoProjeto.Show;
end;

procedure TfMain.A0308Execute(Sender: TObject);
begin
  if fVisaoFaturamento = nil then
  begin
    Application.CreateForm( TfVisaoFaturamento, fVisaoFaturamento );
    AdicionaMenu( fVisaoFaturamento );
  end
  else
    fVisaoFaturamento.Show;
end;

procedure TfMain.A0809Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto = nil then
  begin
    Application.CreateForm( TfVisaoCondicaoPagto, fVisaoCondicaoPagto );
    AdicionaMenu( fVisaoCondicaoPagto );
  end
  else
    fVisaoCondicaoPagto.Show;
end;

procedure TfMain.A080901Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto <> nil then
    fVisaoCondicaoPagto.sbNovoClick(Nil);
end;

procedure TfMain.A080903Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto <> nil then
    fVisaoCondicaoPagto.sbExcluirClick(Nil);
end;

procedure TfMain.A080904Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto <> nil then
    fVisaoCondicaoPagto.sbEditarClick(Nil);
end;

procedure TfMain.A080905Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto <> nil then
    fVisaoCondicaoPagto.sbAtualizarClick(Nil);
end;

procedure TfMain.A080906Execute(Sender: TObject);
begin
  if fVisaoCondicaoPagto <> nil then
    fVisaoCondicaoPagto.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0810Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega = nil then
  begin
    Application.CreateForm( TfVisaoPrazoEntrega, fVisaoPrazoEntrega );
    AdicionaMenu( fVisaoPrazoEntrega );
  end
  else
    fVisaoPrazoEntrega.Show;
end;

procedure TfMain.A081001Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega <> nil then
    fVisaoPrazoEntrega.sbNovoClick(Nil);
end;

procedure TfMain.A081003Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega <> nil then
    fVisaoPrazoEntrega.sbExcluirClick(Nil);
end;

procedure TfMain.A081004Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega <> nil then
    fVisaoPrazoEntrega.sbEditarClick(Nil);
end;

procedure TfMain.A081005Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega <> nil then
    fVisaoPrazoEntrega.sbAtualizarClick(Nil);
end;

procedure TfMain.A081006Execute(Sender: TObject);
begin
  if fVisaoPrazoEntrega <> nil then
    fVisaoPrazoEntrega.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0903Execute(Sender: TObject);
begin
  if fVisaoProposta = nil then
  begin
    Application.CreateForm( TfVisaoProposta, fVisaoProposta );
    AdicionaMenu( fVisaoProposta );
  end
  else
    fVisaoProposta.Show;
end;

procedure TfMain.A090301Execute(Sender: TObject);
begin
  if fVisaoProposta <> nil then
    fVisaoProposta.sbNovoClick(Nil);
end;

procedure TfMain.A090303Execute(Sender: TObject);
begin
  if fVisaoProposta <> nil then
    fVisaoProposta.sbExcluirClick(Nil);
end;

procedure TfMain.A090304Execute(Sender: TObject);
begin
  if fVisaoProposta <> nil then
    fVisaoProposta.sbEditarClick(Nil);
end;

procedure TfMain.A090305Execute(Sender: TObject);
begin
  if fVisaoProposta <> nil then
    fVisaoProposta.sbAtualizarClick(Nil);
end;

procedure TfMain.A090306Execute(Sender: TObject);
begin
  if fVisaoProposta <> nil then
    fVisaoProposta.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0309Execute(Sender: TObject);
begin
  if fVisaoDRE = nil then
  begin
    Application.CreateForm( TfVisaoDRE, fVisaoDRE );
    AdicionaMenu( fVisaoDRE );
  end
  else
    fVisaoDRE.Show;
end;

procedure TfMain.A0811Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo = nil then
  begin
    Application.CreateForm( TfVisaoCustoAdministrativo, fVisaoCustoAdministrativo );
    AdicionaMenu( fVisaoCustoAdministrativo );
  end
  else
    fVisaoCustoAdministrativo.Show;
end;

procedure TfMain.A081101Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo <> nil then
    fVisaoCustoAdministrativo.sbNovoClick(Nil);
end;

procedure TfMain.A081103Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo <> nil then
    fVisaoCustoAdministrativo.sbExcluirClick(Nil);
end;

procedure TfMain.A081104Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo <> nil then
    fVisaoCustoAdministrativo.sbEditarClick(Nil);
end;

procedure TfMain.A081105Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo <> nil then
    fVisaoCustoAdministrativo.sbAtualizarClick(Nil);
end;

procedure TfMain.A081106Execute(Sender: TObject);
begin
  if fVisaoCustoAdministrativo <> nil then
    fVisaoCustoAdministrativo.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0904Execute(Sender: TObject);
begin
  if fVisaoVisita = nil then
  begin
    Application.CreateForm( TfVisaoVisita, fVisaoVisita );
    AdicionaMenu( fVisaoVisita );
  end
  else
    fVisaoVisita.Show;
end;

procedure TfMain.A090401Execute(Sender: TObject);
begin
  if fVisaoVisita <> nil then
    fVisaoVisita.sbNovoClick(Nil);
end;

procedure TfMain.A090403Execute(Sender: TObject);
begin
  if fVisaoVisita <> nil then
    fVisaoVisita.sbExcluirClick(Nil);
end;

procedure TfMain.A090404Execute(Sender: TObject);
begin
  if fVisaoVisita <> nil then
    fVisaoVisita.sbEditarClick(Nil);
end;

procedure TfMain.A090405Execute(Sender: TObject);
begin
  if fVisaoVisita <> nil then
    fVisaoVisita.sbAtualizarClick(Nil);
end;

procedure TfMain.A090406Execute(Sender: TObject);
begin
  if fVisaoVisita <> nil then
    fVisaoVisita.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0310Execute(Sender: TObject);
begin
  if fRelatorioDespesasComercial = nil then
  begin
    Application.CreateForm( TfRelatorioDespesasComercial, fRelatorioDespesasComercial );
    AdicionaMenu( fRelatorioDespesasComercial );
  end
  else
    fRelatorioDespesasComercial.Show;
end;

procedure TfMain.A031001Execute(Sender: TObject);
begin
  if fRelatorioDespesasComercial <> nil then
    fRelatorioDespesasComercial.SelecionaEmpresa1Click(Nil);
end;

procedure TfMain.A031002Execute(Sender: TObject);
begin
  if fRelatorioDespesasComercial <> nil then
    fRelatorioDespesasComercial.btEnviaEmailClick(Nil);
end;

procedure TfMain.A0311Execute(Sender: TObject);
begin
  if fVisaoAgenda = nil then
  begin
    Application.CreateForm( TfVisaoAgenda, fVisaoAgenda );
    AdicionaMenu( fVisaoAgenda );
  end
  else
    fVisaoAgenda.Show;
end;

procedure TfMain.A0704Execute(Sender: TObject);
begin
  if fVisaoFeriado = nil then
  begin
    Application.CreateForm( TfVisaoFeriado, fVisaoFeriado );
    AdicionaMenu( fVisaoFeriado );
  end
  else
    fVisaoFeriado.Show;
end;

procedure TfMain.A070401Execute(Sender: TObject);
begin
  if fVisaoFeriado <> nil then
    fVisaoFeriado.sbNovoClick(Nil);
end;

procedure TfMain.A070403Execute(Sender: TObject);
begin
  if fVisaoFeriado <> nil then
    fVisaoFeriado.sbExcluirClick(Nil);
end;

procedure TfMain.A070404Execute(Sender: TObject);
begin
  if fVisaoFeriado <> nil then
    fVisaoFeriado.sbEditarClick(Nil);
end;

procedure TfMain.A070405Execute(Sender: TObject);
begin
  if fVisaoFeriado <> nil then
    fVisaoFeriado.sbAtualizarClick(Nil);
end;

procedure TfMain.A070406Execute(Sender: TObject);
begin
  if fVisaoFeriado <> nil then
    fVisaoFeriado.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0812Execute(Sender: TObject);
begin
  if fVisaoContato = nil then
  begin
    Application.CreateForm( TfVisaoContato, fVisaoContato );
    AdicionaMenu( fVisaoContato );
  end
  else
    fVisaoContato.Show;
end;

procedure TfMain.A081201Execute(Sender: TObject);
begin
  if fVisaoContato <> nil then
    fVisaoContato.sbNovoClick(Nil);
end;

procedure TfMain.A081203Execute(Sender: TObject);
begin
  if fVisaoContato <> nil then
    fVisaoContato.sbExcluirClick(Nil);
end;

procedure TfMain.A081204Execute(Sender: TObject);
begin
  if fVisaoContato <> nil then
    fVisaoContato.sbEditarClick(Nil);
end;

procedure TfMain.A081205Execute(Sender: TObject);
begin
  if fVisaoContato <> nil then
    fVisaoContato.sbAtualizarClick(Nil);
end;

procedure TfMain.A081206Execute(Sender: TObject);
begin
  if fVisaoContato <> nil then
    fVisaoContato.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0312Execute(Sender: TObject);
begin
  if fVisaoConsultaContato = nil then
  begin
    Application.CreateForm( TfVisaoConsultaContato, fVisaoConsultaContato );
    AdicionaMenu( fVisaoConsultaContato );
  end
  else
    fVisaoConsultaContato.Show;
end;

procedure TfMain.A0705Execute(Sender: TObject);
begin
  if fVisaoTipoVisita = nil then
  begin
    Application.CreateForm( TfVisaoTipoVisita, fVisaoTipoVisita );
    AdicionaMenu( fVisaoTipoVisita );
  end
  else
    fVisaoTipoVisita.Show;
end;

procedure TfMain.A070501Execute(Sender: TObject);
begin
  if fVisaoTipoVisita <> nil then
    fVisaoTipoVisita.sbNovoClick(Nil);
end;

procedure TfMain.A070503Execute(Sender: TObject);
begin
  if fVisaoTipoVisita <> nil then
    fVisaoTipoVisita.sbExcluirClick(Nil);
end;

procedure TfMain.A070504Execute(Sender: TObject);
begin
  if fVisaoTipoVisita <> nil then
    fVisaoTipoVisita.sbEditarClick(Nil);
end;

procedure TfMain.A070505Execute(Sender: TObject);
begin
  if fVisaoTipoVisita <> nil then
    fVisaoTipoVisita.sbAtualizarClick(Nil);
end;

procedure TfMain.A070506Execute(Sender: TObject);
begin
  if fVisaoTipoVisita <> nil then
    fVisaoTipoVisita.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0905Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta = nil then
  begin
    Application.CreateForm( TfVisaoEnvioMalaDireta, fVisaoEnvioMalaDireta );
    AdicionaMenu( fVisaoEnvioMalaDireta );
  end
  else
    fVisaoEnvioMalaDireta.Show;
end;

procedure TfMain.A090501Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta <> nil then
    fVisaoEnvioMalaDireta.sbNovoClick(Nil);
end;

procedure TfMain.A090503Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta <> nil then
    fVisaoEnvioMalaDireta.sbExcluirClick(Nil);
end;

procedure TfMain.A090504Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta <> nil then
    fVisaoEnvioMalaDireta.sbEditarClick(Nil);
end;

procedure TfMain.A090505Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta <> nil then
    fVisaoEnvioMalaDireta.sbAtualizarClick(Nil);
end;

procedure TfMain.A090506Execute(Sender: TObject);
begin
  if fVisaoEnvioMalaDireta <> nil then
    fVisaoEnvioMalaDireta.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A081301Execute(Sender: TObject);
begin
  if fVisaoHabilidade <> nil then
    fVisaoHabilidade.sbNovoClick(Nil);
end;

procedure TfMain.A0813Execute(Sender: TObject);
begin
  if fVisaoHabilidade = nil then
  begin
    Application.CreateForm( TfVisaoHabilidade, fVisaoHabilidade );
    AdicionaMenu( fVisaoHabilidade );
  end
  else
    fVisaoHabilidade.Show;
end;

procedure TfMain.A081303Execute(Sender: TObject);
begin
  if fVisaoHabilidade <> nil then
    fVisaoHabilidade.sbExcluirClick(Nil);
end;

procedure TfMain.A081304Execute(Sender: TObject);
begin
  if fVisaoHabilidade <> nil then
    fVisaoHabilidade.sbEditarClick(Nil);
end;

procedure TfMain.A081305Execute(Sender: TObject);
begin
  if fVisaoHabilidade <> nil then
    fVisaoHabilidade.sbAtualizarClick(Nil);
end;

procedure TfMain.A081306Execute(Sender: TObject);
begin
  if fVisaoHabilidade <> nil then
    fVisaoHabilidade.sbAlteraColunaClick(Nil);
end;

procedure TfMain.A0906Execute(Sender: TObject);
begin
  if fVisaoForecast = nil then
  begin
    Application.CreateForm( TfVisaoForecast, fVisaoForecast );
    AdicionaMenu( fVisaoForecast );
  end
  else
    fVisaoForecast.Show;
end;

procedure TfMain.A090601Execute(Sender: TObject);
begin
  if fVisaoForecast <> nil then
    fVisaoForecast.sbNovoClick(Nil);
end;

procedure TfMain.A090603Execute(Sender: TObject);
begin
  if fVisaoForecast <> nil then
    fVisaoForecast.sbExcluirClick(Nil);
end;

procedure TfMain.A090604Execute(Sender: TObject);
begin
  if fVisaoForecast <> nil then
    fVisaoForecast.sbEditarClick(Nil);
end;

procedure TfMain.A090605Execute(Sender: TObject);
begin
  if fVisaoForecast <> nil then
    fVisaoForecast.sbAtualizarClick(Nil);
end;

procedure TfMain.A090606Execute(Sender: TObject);
begin
  if fVisaoForecast <> nil then
    fVisaoForecast.sbAlteraColunaClick(Nil);
end;

end.
{Application.CreateForm( TfrmVisaoProcessos, frmVisaoProcessos );
LockWindowUpdate(frmVisaoProcessos.Handle);
frmVisaoProcessos.FormStyle := fsNormal;
frmVisaoProcessos.Visible := false;
LockWindowUpdate(0);
frmVisaoProcessos.ShowModal;}

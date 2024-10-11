unit myRapFuncs;

interface

uses Forms, raFunc ,ppRTTI, dialogs, sysutils,
  Windows, Messages, Classes, Graphics, Controls,
  ComCtrls, ExtCtrls, StdCtrls, JPEG, 
  shellapi;

type

TmyAtualizaDataOPFunction = class (TraSystemFunction)
  public
    class function Category: String; override;
  end;

TmyApplicationAtualizaDataOPFunction = class (TmyAtualizaDataOPFunction)
  public
    procedure ExecuteFunction(aParams: TraParamList); override;
    class function GetSignature: String; override;
    class function HasParams: Boolean; override;
  end;

TmyFileExistsFunction = class (TraSystemFunction)
  public
    class function Category: String; override;
  end;

TmyApplicationFileExistsFunction = class (TmyFileExistsFunction)
  public
    procedure ExecuteFunction(aParams: TraParamList); override;
    class function GetSignature: String; override;
    class function HasParams: Boolean; override;
  end;

TmyExtensoFuncition = class (TraSystemFunction)
  public
    class function Category: String; override;
  end;

TmyApplicationExtensoFuncition = class (TmyExtensoFuncition)
  public
    procedure ExecuteFunction(aParams: TraParamList); override;
    class function GetSignature: String; override;
    class function HasParams: Boolean; override;
  end;

implementation

uses uDM, uFuncCustom;

class function TmyAtualizaDataOPFunction.Category: String;
begin
  result := 'AtualizaDataOP';
end;

class function TmyFileExistsFunction.Category: String;
begin
  result := 'FileExists';
end;

class function TmyExtensoFuncition.Category: String;
begin
  result := 'Extenso';
end;

procedure TmyApplicationFileExistsFunction.ExecuteFunction(aParams: TraParamList);
var
   lsResult: Boolean;
   filePath : String;
begin
   getParamValue(0,filePath);
   lsResult := FileExists(filePath);
   SetParamValue(1, lsResult);
end;

procedure TmyApplicationExtensoFuncition.ExecuteFunction(aParams: TraParamList);
var
   lsResult: string;
   Valor_aux : Extended;
begin
   getParamValue(0,Valor_aux);
   lsResult := extenso( Valor_aux );
   SetParamValue(1, lsResult);
end;

function AtualizaDataEmissao : string;
begin
end;

procedure TmyApplicationAtualizaDataOPFunction.ExecuteFunction(aParams: TraParamList);
var
  lsResult: string;
begin
  lsResult := AtualizaDataEmissao;
  SetParamValue(0, lsResult);
end;

class function TmyApplicationFileExistsFunction.GetSignature: String;
begin
  result := 'function FileExists(aString : string) : boolean;';
end;

class function TmyApplicationExtensoFuncition.GetSignature: String;
begin
  result := 'function Extenso(Value : Extended) : string;';
end;

class function TmyApplicationAtualizaDataOPFunction.GetSignature: String;
begin
  result := 'function ApplicationAtualizaDataOP: string;';
end;

class function TmyApplicationAtualizaDataOPFunction.HasParams: Boolean;
begin
  result := False;
end;

class function TmyApplicationFileExistsFunction.HasParams: Boolean;
begin
  result := true;
end;

class function TmyApplicationExtensoFuncition.HasParams: Boolean;
begin
  result := true;
end;

initialization
  raRegisterFunction('ApplicationAtualizaDataOP', TmyApplicationAtualizaDataOPFunction);
  raRegisterFunction('FileExists', TmyApplicationFileExistsFunction);
  raRegisterFunction('Extenso', TmyApplicationExtensoFuncition);

end.

object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 359
  Top = 217
  Height = 661
  Width = 513
  object virux: TDatabase
    AliasName = 'CorporeRM'
    DatabaseName = 'BD'
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=rm'
      'PASSWORD=rm')
    SessionName = 'Default'
    AfterConnect = viruxAfterConnect
    Left = 50
    Top = 16
  end
  object dsUser: TDataSource
    DataSet = qUser
    Left = 51
    Top = 72
  end
  object qUser: TQuery
    DatabaseName = 'BD'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT SENHA'
      'FROM  CRMUSUARIO'
      'WHERE CODUSUARIO =:P_CODUSUARIO')
    Left = 114
    Top = 72
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODUSUARIO'
        ParamType = ptInput
      end>
    object qUserSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'BD.RCUSUARIO.SENHA'
      Size = 100
    end
  end
  object qUsuario: TQuery
    AfterInsert = qUsuarioAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMUSUARIO')
    Left = 114
    Top = 120
    object qUsuarioCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODUSUARIO'
      Origin = 'BD.RCUSUARIO.CODUSUARIO'
    end
    object qUsuarioSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'BD.RCUSUARIO.SENHA'
      Size = 100
    end
    object qUsuarioEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.RCUSUARIO.EMAIL'
      FixedChar = True
      Size = 255
    end
    object qUsuarioNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.RCUSUARIO.NOME'
      FixedChar = True
      Size = 50
    end
    object qUsuarioESCONDEMENU: TSmallintField
      FieldName = 'ESCONDEMENU'
      Origin = 'BD.RCUSUARIO.ESCONDEMENU'
    end
    object qUsuarioAPMENU: TSmallintField
      FieldName = 'APMENU'
      Origin = 'BD.RCUSUARIO.APMENU'
    end
    object qUsuarioAPSTATUS: TSmallintField
      FieldName = 'APSTATUS'
      Origin = 'BD.RCUSUARIO.APSTATUS'
    end
    object qUsuarioALTERARATUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'Supervisor'
      FieldName = 'ALTERARATUSUARIO'
      Origin = 'BD.CRMUSUARIO.ALTERARATUSUARIO'
      FixedChar = True
      Size = 1
    end
    object qUsuarioEMITEFATURA: TStringField
      FieldName = 'EMITEFATURA'
      Origin = 'BD.CRMUSUARIO.EMITEFATURA'
      FixedChar = True
      Size = 1
    end
    object qUsuarioPERMITEFATURAMENTO: TStringField
      FieldName = 'PERMITEFATURAMENTO'
      Origin = 'BD.CRMUSUARIO.PERMITEFATURAMENTO'
      FixedChar = True
      Size = 1
    end
    object qUsuarioEDITAAGENDA: TStringField
      FieldName = 'EDITAAGENDA'
      Origin = 'BD.CRMUSUARIO.EDITAAGENDA'
      FixedChar = True
      Size = 1
    end
    object qUsuarioIDCRMFILIALRAT: TSmallintField
      FieldName = 'IDCRMFILIALRAT'
      Origin = 'BD.CRMUSUARIO.IDCRMFILIALRAT'
    end
  end
  object dsUsuario: TDataSource
    DataSet = qUsuario
    Left = 51
    Top = 120
  end
  object dsPerfil: TDataSource
    DataSet = qPerfil
    Left = 51
    Top = 176
  end
  object qPerfil: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMPERFIL'
      'WHERE APLICACAO =:P_APLICACAO')
    Left = 114
    Top = 176
    ParamData = <
      item
        DataType = ftString
        Name = 'P_APLICACAO'
        ParamType = ptInput
      end>
    object qPerfilCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.RCPERFIL.CODCOLIGADA'
    end
    object qPerfilMENUS: TMemoField
      DisplayLabel = 'Menus'
      FieldName = 'MENUS'
      Origin = 'BD.RCPERFIL.MENUS'
      BlobType = ftMemo
      Size = 1
    end
    object qPerfilAPLICACAO: TStringField
      DisplayLabel = 'Aplica'#231#227'o'
      FieldName = 'APLICACAO'
      Origin = 'BD.RCPERFIL.APLICACAO'
      Size = 2
    end
    object qPerfilCODPERFIL: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Perfil'
      FieldName = 'CODPERFIL'
      Origin = 'BD.RCPERFIL.CODPERFIL'
      FixedChar = True
      Size = 10
    end
    object qPerfilNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.RCPERFIL.NOME'
      FixedChar = True
      Size = 50
    end
    object qPerfilCLIENTEFORNECEDOR: TStringField
      FieldName = 'CLIENTEFORNECEDOR'
      Origin = 'BD.CRMPERFIL.CLIENTEFORNECEDOR'
      FixedChar = True
      Size = 1
    end
  end
  object dsAcesso: TDataSource
    DataSet = qAcesso
    Left = 51
    Top = 224
  end
  object qAcesso: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMACESSO'
      'WHERE APLICACAO =:P_APLICACAO')
    Left = 114
    Top = 224
    ParamData = <
      item
        DataType = ftString
        Name = 'P_APLICACAO'
        ParamType = ptInput
      end>
    object qAcessoCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.RCACESSO.CODCOLIGADA'
    end
    object qAcessoCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Origin = 'BD.RCACESSO.CODUSUARIO'
      FixedChar = True
      Size = 25
    end
    object qAcessoAPLICACAO: TStringField
      Tag = 1
      DisplayLabel = 'Aplica'#231#227'o'
      FieldName = 'APLICACAO'
      Origin = 'BD.RCACESSO.APLICACAO'
      FixedChar = True
      Size = 2
    end
    object qAcessoCODPERFIL: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Perfil'
      FieldName = 'CODPERFIL'
      Origin = 'BD.RCACESSO.CODPERFIL'
      FixedChar = True
      Size = 10
    end
  end
  object QAux: TQuery
    DatabaseName = 'BD'
    Left = 200
    Top = 168
  end
  object qAjuda1: TQuery
    DatabaseName = 'BD'
    Left = 200
    Top = 72
  end
  object qParTotal: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMPARAMETROS'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA')
    Left = 200
    Top = 120
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qParTotalCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPARAMETROS.CODCOLIGADA'
    end
    object qParTotalENTERCOMOTAB: TIntegerField
      FieldName = 'ENTERCOMOTAB'
      Origin = 'BD.CRMPARAMETROS.ENTERCOMOTAB'
    end
    object qParTotalUSARFILTROANTES: TIntegerField
      FieldName = 'USARFILTROANTES'
      Origin = 'BD.CRMPARAMETROS.USARFILTROANTES'
    end
  end
  object dsParametro: TDataSource
    DataSet = qParametro
    Left = 51
    Top = 272
  end
  object qParametro: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMPARAMETROS'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA')
    Left = 114
    Top = 272
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qParametroCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.RCPARAMETROS.CODCOLIGADA'
    end
    object qParametroENTERCOMOTAB: TIntegerField
      FieldName = 'ENTERCOMOTAB'
      Origin = 'BD.RCPARAMETROS.ENTERCOMOTAB'
    end
    object qParametroUSARFILTROANTES: TIntegerField
      FieldName = 'USARFILTROANTES'
      Origin = 'BD.RCPARAMETROS.USARFILTROANTES'
    end
    object qParametroMASCARAPLANOFIN: TStringField
      FieldName = 'MASCARAPLANOFIN'
      Origin = 'BD.CRMPARAMETROS.MASCARAPLANOFIN'
      FixedChar = True
      Size = 35
    end
    object qParametroMASCARATIPODOC: TStringField
      FieldName = 'MASCARATIPODOC'
      Origin = 'BD.CRMPARAMETROS.MASCARATIPODOC'
      FixedChar = True
      Size = 35
    end
    object qParametroMASCARANUMDOC: TStringField
      FieldName = 'MASCARANUMDOC'
      Origin = 'BD.CRMPARAMETROS.MASCARANUMDOC'
      FixedChar = True
      Size = 35
    end
    object qParametroHORARIOINICIALENVIOEMAIL: TDateTimeField
      FieldName = 'HORARIOINICIALENVIOEMAIL'
      Origin = 'BD.CRMPARAMETROS.HORARIOINICIALENVIOEMAIL'
    end
  end
  object cxCorGrids: TcxStyleRepository
    Left = 200
    Top = 16
    PixelsPerInch = 96
    object cxStyleLinhaImpar: TcxStyle
    end
    object cxStyleLinhaPar: TcxStyle
      AssignedValues = [svColor]
      Color = 16776176
    end
  end
  object QAux2: TQuery
    DatabaseName = 'BD'
    Left = 200
    Top = 215
  end
  object dsEmail: TDataSource
    DataSet = qEmail
    Left = 53
    Top = 321
  end
  object qEmail: TQuery
    AfterInsert = qEmailAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMEMAIL'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA')
    Left = 114
    Top = 321
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qEmailCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMEMAIL.CODCOLIGADA'
    end
    object qEmailDE: TStringField
      FieldName = 'DE'
      Origin = 'BD.CRMEMAIL.DE'
      FixedChar = True
      Size = 100
    end
    object qEmailCOPIA: TStringField
      FieldName = 'COPIA'
      Origin = 'BD.CRMEMAIL.COPIA'
      FixedChar = True
      Size = 255
    end
    object qEmailCOPIAOCULTA: TStringField
      FieldName = 'COPIAOCULTA'
      Origin = 'BD.CRMEMAIL.COPIAOCULTA'
      FixedChar = True
      Size = 255
    end
    object qEmailSERVIDORSMTP: TStringField
      FieldName = 'SERVIDORSMTP'
      Origin = 'BD.CRMEMAIL.SERVIDORSMTP'
      FixedChar = True
      Size = 100
    end
    object qEmailUSUARIO: TStringField
      FieldName = 'USUARIO'
      Origin = 'BD.CRMEMAIL.USUARIO'
      FixedChar = True
      Size = 100
    end
    object qEmailSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'BD.CRMEMAIL.SENHA'
      FixedChar = True
      Size = 100
    end
    object qEmailPORTA: TBCDField
      FieldName = 'PORTA'
      Origin = 'BD.CRMEMAIL.PORTA'
      Precision = 3
      Size = 0
    end
    object qEmailUTILIZAAUTENTICACAO: TStringField
      FieldName = 'UTILIZAAUTENTICACAO'
      Origin = 'BD.CRMEMAIL.UTILIZAAUTENTICACAO'
      FixedChar = True
      Size = 1
    end
    object qEmailIDCRMEMAIL: TIntegerField
      FieldName = 'IDCRMEMAIL'
      Origin = 'BD.CRMEMAIL.IDCRMEMAIL'
    end
    object qEmailEMAILSUPERVISOR: TStringField
      FieldName = 'EMAILSUPERVISOR'
      Origin = 'BD.CRMEMAIL.EMAILSUPERVISOR'
      FixedChar = True
      Size = 100
    end
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 198
    Top = 321
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object IntegerField2: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object StringField1: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object StringField2: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object StringField3: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object StringField4: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object StringField5: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object FloatField1: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object FloatField2: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object IntegerField3: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object StringField6: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object StringField7: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 198
    Top = 273
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMFILIAL'
      '  WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 112
    Top = 379
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object qFilialCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object qFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object qFilialREPASSEIMPOSTO: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object qFilialUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qFilialDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object qFilialUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qFilialDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 54
    Top = 379
  end
  object dsRelDespesaGeral: TDataSource
    DataSet = qRelDespesaGeral
    Left = 64
    Top = 472
  end
  object qRelDespesaGeral: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT RESUMO.NOMEFILIAL,'
      '       RESUMO.NOMECOLABORADOR,'
      '       COALESCE(SUM(RESUMO.TOTALDESPESAS), 0) DESPESAS,'
      '       COALESCE(SUM(RESUMO.TOTAL_COMISSAO), 0) COMISSAO,'
      
        '       COALESCE(SUM(RESUMO.TOTALDESPESAS), 0) + COALESCE(SUM(RES' +
        'UMO.TOTAL_COMISSAO), 0) TOTAL'
      '  FROM '
      ''
      '(SELECT * ,'
      'CAST((SELECT SA.DESCRICAO '
      '        FROM CRMTABELA SA,'
      '             CRMTABELACOLABORADOR SB'
      '       WHERE SA.CODCOLIGADA = SB.CODCOLIGADA'
      '         AND SA.IDCRMTABELA = SB.IDCRMTABELA'
      
        '         AND SB.IDCRMCOLABORADOR = XXXX.IDCRMCOLABORADOR) AS VAR' +
        'CHAR(50)) TABELA'
      'FROM (SELECT CODCOLIGADA,'
      '             IDCRMCOLABORADOR,'
      '             NOMECOLABORADOR,'
      '             FUNCAO,'
      '             IDCRMFILIAL,'
      '             NOMEFILIAL,'
      '             SUM(QTDHORAS) QTDHORAS,'
      '             SUM(VALOR_TOTAL_COMISSAO_CALCULADO) TOTAL_COMISSAO,'
      '             0 TOTALDESPESAS'
      '        FROM (SELECT *,'
      '                     CASE '
      
        '                       WHEN VALOR_COMISSAO_PJ > 0 THEN VALOR_COM' +
        'ISSAO_PJ * QTDHORAS '
      
        '                       WHEN VALOR_AGREGADO > 0 THEN VALOR_AGREGA' +
        'DO * QTDHORAS '
      
        '                       ELSE  (VALOR_COMISSAO_CLT / TOTAL_HORAS)*' +
        'QTDHORAS '
      '                     END VALOR_TOTAL_COMISSAO_CALCULADO'
      '                FROM (SELECT *,'
      '                             (SELECT F.VALORCOMISSAO '
      '                                FROM CRMTABELA SA (NOLOCK),'
      
        '                                     CRMTABELACOLABORADOR SB (NO' +
        'LOCK), '
      '                                     CRMTABELAFAIXA F(NOLOCK)'
      
        '                               WHERE SA.CODCOLIGADA = SB.CODCOLI' +
        'GADA'
      
        '                                 AND SA.IDCRMTABELA = SB.IDCRMTA' +
        'BELA'
      
        '                                 AND SB.IDCRMCOLABORADOR = X.IDC' +
        'RMCOLABORADOR'
      '                                 AND SA.FREELANCER = '#39'N'#39
      
        '                                 AND F.IDCRMTABELA = SA.IDCRMTAB' +
        'ELA'
      
        '                                 AND F.FAIXAINICIAL <= X.TOTAL_H' +
        'ORAS '
      
        '                                 AND F.FAIXAFINAL >= X.TOTAL_HOR' +
        'AS ) VALOR_COMISSAO_CLT'
      '                         FROM (SELECT A.CODCOLIGADA,'
      '                                      A.DATA,'
      '                                      A.IDCRMRAT,'
      '                                      A.IDCRMCOLABORADOR,'
      '                                      D.NOME NOMECOLABORADOR,'
      
        #9'                                  ISNULL(( SELECT X.IDCRMCOLABO' +
        'RADOR FROM CRMCOLABORADORAGREGADO X(NOLOCK) WHERE X.IDCRMCOLABOR' +
        'ADORAGREGADO = D.IDCRMCOLABORADOR ),A.IDCRMCOLABORADOR) IDCRMCOL' +
        'ABORADORPAI,'
      
        #9'                                  ISNULL(( SELECT Y.NOME FROM C' +
        'RMCOLABORADORAGREGADO X(NOLOCK), CRMCOLABORADOR Y(NOLOCK) WHERE ' +
        'X.IDCRMCOLABORADORAGREGADO = D.IDCRMCOLABORADOR AND Y.IDCRMCOLAB' +
        'ORADOR = X.IDCRMCOLABORADOR ),D.NOME) NOMECOLABORADORPAI,'
      '                                      D.TIPOCOMISSIONAMENTO,'
      '                                      D.IDCRMFILIAL,'
      '                                      E.NOME NOMEFILIAL,'
      '                                      A.QTDHORAS,'
      #9'                                  F.DESCRICAO FUNCAO,'
      
        #9'                                  (SELECT SUM(X.QTDHORAS) FROM ' +
        'CRMRAT X(NOLOCK) WHERE X.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR A' +
        'ND X.DATA BETWEEN '#39'2013-01-01'#39' AND '#39'2013-02-01'#39'  ) TOTAL_HORAS,'
      
        '                                      CAST((SELECT SA.DESCRICAO ' +
        'FROM CRMTABELA SA, CRMTABELACOLABORADOR SB WHERE SA.CODCOLIGADA ' +
        '= SB.CODCOLIGADA AND SA.IDCRMTABELA = SB.IDCRMTABELA AND SB.IDCR' +
        'MCOLABORADOR = D.IDCRMCOLABORADOR) AS VARCHAR(50)) TABELACOMISSA' +
        'O,'
      
        '                                      ISNULL(CAST((SELECT CASE W' +
        'HEN ISNULL(C.VALORHORACOMISSAO,0) < 0 THEN C.VALORHORACOMISSAO E' +
        'LSE F.VALORCOMISSAO END '
      '                                 FROM CRMTABELA SA (NOLOCK),'
      
        '                                      CRMTABELACOLABORADOR SB (N' +
        'OLOCK), '
      '                                      CRMTABELAFAIXA F(NOLOCK)'
      
        '                                WHERE SA.CODCOLIGADA = SB.CODCOL' +
        'IGADA'
      
        '                                  AND SA.IDCRMTABELA = SB.IDCRMT' +
        'ABELA'
      
        '                                  AND SB.IDCRMCOLABORADOR = D.ID' +
        'CRMCOLABORADOR'
      '                                  AND SA.FREELANCER = '#39'S'#39
      
        '                                  AND F.IDCRMTABELA = SA.IDCRMTA' +
        'BELA) AS VARCHAR(50)),0) VALOR_COMISSAO_PJ,'
      
        #9#9#9#9#9#9#9#9'ISNULL(( SELECT 1 FROM CRMCOLABORADORAGREGADO X(NOLOCK) ' +
        'WHERE X.IDCRMCOLABORADORAGREGADO = D.IDCRMCOLABORADOR ),0) AGREG' +
        'ADO,'
      
        #9#9#9#9#9#9#9#9'ISNULL(( SELECT VALORHORA FROM CRMCOLABORADORAGREGADO X(' +
        'NOLOCK) WHERE X.IDCRMCOLABORADORAGREGADO = D.IDCRMCOLABORADOR ),' +
        '0) VALOR_AGREGADO'
      '  FROM CRMRAT A(NOLOCK),'
      '       CRMPROJETO C(NOLOCK),'
      '       CRMCOLABORADOR D(NOLOCK),'
      '       CRMFILIAL E (NOLOCK),'
      #9'   CRMFUNCAO F(NOLOCK)'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.CODCOLIGADA = C.CODCOLIGADA'
      '   AND A.IDCRMPROJETO = C.IDCRMPROJETO'
      '   AND A.CODCOLIGADA = D.CODCOLIGADA'
      '   AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR'
      '   AND C.IDCRMFILIAL = E.IDCRMFILIAL'
      '   --FILTROFILIAL1'
      '   AND D.CODCOLIGADA = E.CODCOLIGADA'
      '   AND F.CODCOLIGADA = D.CODCOLIGADA'
      '   AND F.IDCRMFUNCAO = D.IDCRMFUNCAO'
      '   AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL'
      '   AND COALESCE(A.RATFATURA, '#39'S'#39') <> '#39'N'#39
      '    ) AS X'
      '  ) AS XX'
      ') AS XXX'
      ''
      'GROUP BY CODCOLIGADA,'
      '         IDCRMCOLABORADOR,'
      '         NOMECOLABORADOR,'
      '         FUNCAO,'
      '         IDCRMFILIAL,'
      '         NOMEFILIAL'
      ''
      ') AS XXXX'
      ''
      'UNION ALL'
      ''
      'SELECT A.CODCOLIGADA,'
      '       A.IDCRMCOLABORADOR,'
      '       MAX(D.NOME) NOMECOLABORADOR,'
      '       MAX(E.DESCRICAO) FUNCAO,'
      '       MAX(F.IDCRMFILIAL) IDCRMFILIAL,'
      '       MAX(F.NOME) NOMEFILIAL,'
      '       0 QTDHORAS,'
      '       0 TOTALCOMISSAO,'
      
        '       SUM(((A.KMDESLOCAMENTO * D.VALORREPASSEKM) + A.VALORPEDAG' +
        'IO + A.VALORALIMENTACAO + A.VALORHOTEL + A.VALORESTACIONAMENTO +' +
        ' A.OUTRASDESPESAS)) TOTALDESPESAS,'
      '       '#39#39' TABELA'
      '  FROM CRMRAT A,'
      '       CRMCLIENTE B,'
      '       CRMPROJETO C,'
      '       CRMCOLABORADOR D,'
      '       CRMFUNCAO E,'
      '       CRMFILIAL F'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.TIPO = '#39'E'#39
      '   AND A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.IDCRMCLIENTE = B.IDCRMCLIENTE'
      '   AND A.CODCOLIGADA = C.CODCOLIGADA'
      '   AND A.IDCRMPROJETO = C.IDCRMPROJETO'
      '   AND A.CODCOLIGADA = D.CODCOLIGADA'
      '   AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR'
      '   AND D.CODCOLIGADA = E.CODCOLIGADA'
      '   AND D.IDCRMFUNCAO = E.IDCRMFUNCAO'
      '   AND D.IDCRMFILIAL = F.IDCRMFILIAL'
      '   --FILTROFILIAL2'
      '   AND D.CODCOLIGADA = F.CODCOLIGADA'
      '   AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL'
      'GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR'
      ') RESUMO'
      'GROUP BY RESUMO.CODCOLIGADA,'
      '         RESUMO.IDCRMCOLABORADOR,'
      '         RESUMO.NOMECOLABORADOR,'
      '         RESUMO.FUNCAO,'
      '         RESUMO.IDCRMFILIAL,'
      '         RESUMO.NOMEFILIAL'
      'ORDER BY RESUMO.NOMEFILIAL,'
      '                    RESUMO.NOMECOLABORADOR')
    Left = 163
    Top = 472
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    object qRelDespesaGeralNOMEFILIAL: TStringField
      FieldName = 'NOMEFILIAL'
      FixedChar = True
      Size = 100
    end
    object qRelDespesaGeralNOMECOLABORADOR: TStringField
      FieldName = 'NOMECOLABORADOR'
      FixedChar = True
      Size = 100
    end
    object qRelDespesaGeralDESPESAS: TFloatField
      FieldName = 'DESPESAS'
    end
    object qRelDespesaGeralCOMISSAO: TFloatField
      FieldName = 'COMISSAO'
    end
    object qRelDespesaGeralTOTAL: TFloatField
      FieldName = 'TOTAL'
    end
  end
  object pprDespesasGeral: TppReport
    AutoStop = False
    DataPipeline = ppbdDespesasGeral
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    AllowPrintToArchive = True
    AllowPrintToFile = True
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 362
    Top = 472
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'ppbdDespesasGeral'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 25665
      mmPrintPosition = 0
      object ppShape4: TppShape
        UserName = 'Shape4'
        ParentHeight = True
        ParentWidth = True
        mmHeight = 25665
        mmLeft = 0
        mmTop = 0
        mmWidth = 197300
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Relat'#243'rio de Despesas e Comiss'#245'es'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 16
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 6646
        mmLeft = 55033
        mmTop = 9790
        mmWidth = 111654
        BandType = 0
      end
      object ppImage1: TppImage
        UserName = 'Image1'
        AlignHorizontal = ahCenter
        AlignVertical = avCenter
        MaintainAspectRatio = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Picture.Data = {
          07544269746D6170C6AE0000424DC6AE0000000000003600000028000000C400
          00004C000000010018000000000090AE0000120B0000120B0000000000000000
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBFB5B6B5AFAFAFF6F6F6FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF6F6F6FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFF7F7
          F7FBFBFBF6F6F6FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8F7F7F7FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFDFE0DFF0F0F0FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFEEEEEEFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFF5F5F5F4F4F4FFFF
          FFFFFFFFFFFFFFFFFFFFF8F8F8FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFE6E6E6ED
          EDEDA6A7A6E8E8E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE7E7E7EFEFEFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF8F8F8FBFBFBF8F8F8FAFAFAFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFE2E2E2EBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEDE
          DEDEF2F2F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFEDEDEDE2E3E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFF3F3F3DEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDF5F6F5FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8F8F8F8FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFF9F9F9FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8E8E8E7E7E7FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3EFEFEFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFDFE0DFFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B9B8F5F5F5FFFF
          FFFFFFFFFFFFFFFFFFFFBABABAE3E3E3B6B7B6E3E3E3FFFFFFFFFFFFFFFFFFFF
          FFFFF5F5F59A9A9AE5E5E5FFFFFFFFFFFFFFFFFFFFFFFFC4C4C49B9C9BAAABAA
          F8F8F8FFFFFFFFFFFFFFFFFFFFFFFFC4C4C4A4A5A4FCFCFCFFFFFFFFFFFFFFFF
          FFEFEFEF959695DFE0DFFFFFFFFFFFFFFFFFFFFFFFFFC5C5C5F3F3F3FFFFFFFF
          FFFFFFFFFFFFFFFFD9D9D99697968C8D8CEDEDEDFFFFFFFFFFFFFFFFFFFFFFFF
          DDDDDD959695959695ECECECFFFFFFFFFFFFFFFFFFFFFFFFC6C7C6DBDBDBC5C5
          C5D8D8D8FFFFFFFFFFFFFFFFFFFFFFFFE7E7E79FA09F939493E5E6E5FFFFFFFF
          FFFFFFFFFFFFFFFFC3C4C3A0A0A0979897F0F0F0FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEDEDE959695A0A1A0BEBEBEFFFF
          FFFFFFFFFFFFFFFFFFFFFDFDFDB4B4B49E9F9EB2B3B2FFFFFFFFFFFFFFFFFFFF
          FFFFEBEBEBB0B1B0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB3B4B3ACACAC
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCCCDCCD8D9D8FFFFFFFFFFFFFFFFFFFFFF
          FFE4E4E49596959E9F9EE8E8E8FFFFFFFFFFFFFFFFFFFFFFFFD2D3D2979797A0
          A0A0F2F3F2FFFFFFFFFFFFFFFFFFFFFFFFB2B2B29E9E9EABACABFBFBFBFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFB4B4B4F4F4F4FFFFFFFFFFFFFFFFFFFFFFFFB6B6B6E1E1E1B2B2B2E1
          E1E1FFFFFFFFFFFFFFFFFFFFFFFFDEDEDEA7A7A7FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFA3A4A3F7F7F7ECECECF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFA3A3A3E6E6
          E6FFFFFFFFFFFFFFFFFFFFFFFFD2D3D2B0B1B0FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFC1C1C1F2F3F2FFFFFFFFFFFFFFFFFFFFFFFFABACABE1E1E1B2B2B2E8E8E8
          FFFFFFFFFFFFFFFFFFFFFFFFB6B7B6DBDBDBE8E8E8EDEDEDFFFFFFFFFFFFFFFF
          FFFFFFFFC3C4C3D9D9D9C0C1C0D5D6D5FFFFFFFFFFFFFFFFFFFFFFFFCECECEE9
          E9E9E5E5E5E6E6E6FFFFFFFFFFFFFFFFFFFFFFFFB9B9B9FEFEFEE4E4E4F0F0F0
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0C1
          C0CDCDCDFCFCFC9A9A9AFEFEFEFFFFFFFFFFFFFFFFFFF2F3F2C5C5C5FFFFFFD7
          D7D7FFFFFFFFFFFFFFFFFFFFFFFFEBEBEBACACACFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFADAEAD949594FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFC9CAC9D6D6
          D6FFFFFFFFFFFFFFFFFFFFFFFFBDBEBDCCCCCCEEEEEEEBEBEBFFFFFFFFFFFFFF
          FFFFFFFFFFAEAEAEE7E7E7E9E9E9F2F3F2FFFFFFFFFFFFFFFFFFFEFEFECDCDCD
          FFFFFF959695F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5B6B5F4F4F4FFFFFFFFFFFFFFFFFFFF
          FFFFB7B7B7E2E2E2B3B3B3E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFDFDFDFACACAC
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0A1A0B8B9B8CDCDCDFBFBFBFFFFFFFFFF
          FFFFFFFFFFFFFFA7A7A7E6E6E6FFFFFFFFFFFFFFFFFFFFFFFFD3D4D3B4B5B4FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFC2C3C2F2F3F2FFFFFFFFFFFFFFFFFFFFFFFF
          A8A9A8E9E9E9B3B3B3E8E8E8FFFFFFFFFFFFFFFFFFFFFFFFB3B3B3A9A9A9C9CA
          C9F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFC4C4C4D9DAD9C2C2C2D6D6D6FFFFFFFF
          FFFFFFFFFFFFFFFFC9CAC9E2E3E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          B3B3B3B9BAB9CACACAF5F6F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFCFCFCFFFFFFF5F5F5989998FEFEFEFFFFFFFFFFFFFF
          FFFFF4F4F4A3A3A3C3C4C3D9DAD9FFFFFFFFFFFFFFFFFFFFFFFFEBEBEBADADAD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEC3C3C3A3A3A3EEEEEEFFFFFFFFFF
          FFFFFFFFFFFFFFCACACAD6D7D6FFFFFFFFFFFFFFFFFFFFFFFFB9BAB9CCCCCCFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA8A9A8B1B1B1CACACAF6F6F6FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFB5B6B5B0B1B0FEFEFEFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5B6B5F4
          F4F4FFFFFFFFFFFFFFFFFFFFFFFFB7B7B7E5E6E5B4B4B4E1E1E1FFFFFFFFFFFF
          FFFFFFFFFFFFE1E1E1ACADACFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA0A1A0D1D1
          D1ACACACECECECFFFFFFFFFFFFFFFFFFFFFFFFA7A7A7E5E6E5FFFFFFFFFFFFFF
          FFFFFFFFFFD3D4D3B4B4B4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC2C3C2F2F3F2
          FFFFFFFFFFFFFFFFFFFFFFFFA9A9A9EBEBEBB4B4B4E8E8E8FFFFFFFFFFFFFFFF
          FFFFFFFFB4B4B4C0C0C0A1A2A1D4D4D4FFFFFFFFFFFFFFFFFFFFFFFFC4C4C4DC
          DDDCC4C4C4D5D5D5FFFFFFFFFFFFFFFFFFFFFFFFCBCBCBE8E8E8FEFEFEFAFAFA
          FFFFFFFFFFFFFFFFFFFFFFFFB6B6B6D5D6D59B9C9BD9D9D9FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6E6E6979897B7
          B7B7FFFFFFFFFFFFFFFFFFFFFFFFF3F3F3B0B0B0D5D5D5959695FFFFFFFFFFFF
          FFFFFFFFFFFFEAEAEAAFB0AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F1F1C8C9
          C8B8B9B8D3D3D3FFFFFFFFFFFFFFFFFFFFFFFFCACACAD6D7D6FFFFFFFFFFFFFF
          FFFFFFFFFFBABABACFCFCFFEFEFEFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFAAABAA
          C8C8C8A1A1A1DEDEDEFFFFFFFFFFFFFFFFFFFFFFFFACACACB9BAB9FAFAFAFEFE
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFB5B6B5F4F4F4FFFFFFFFFFFFFFFFFFFFFFFFAFAFAFBFC0BF
          A6A7A6E7E7E7FFFFFFFFFFFFFFFFFFFFFFFFD4D4D4A3A3A3FAFAFAFFFFFFFFFF
          FFFFFFFFFFFFFFAAABAAD3D3D3BABBBAF5F5F5FFFFFFFFFFFFFFFFFFFFFFFFA7
          A7A7E5E6E5FFFFFFFFFFFFFFFFFFFFFFFFD3D4D3B4B4B4FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFBFC0BFF2F2F2FFFFFFFFFFFFFFFFFFFFFFFFB4B4B4BEBEBE9E9F
          9EE8E8E8FFFFFFFFFFFFFFFFFFFFFFFFC3C4C3BCBCBCA7A7A7E2E3E2FFFFFFFF
          FFFFFFFFFFFFFFFFC0C0C0C0C1C0A6A6A6DADADAFFFFFFFFFFFFFFFFFFFFFFFF
          D6D7D6C8C9C8AFAFAFD7D7D7FFFFFFFFFFFFFFFFFFFFFFFFB7B7B7DBDBDBA1A1
          A1E8E8E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFE2E3E2909090D3D4D3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8BDBDBD
          D8D9D8A6A7A6FFFFFFFFFFFFFFFFFFFFFFFFEDEDED8E8E8EE8E8E8FFFFFFFFFF
          FFFFFFFFFFFFFFD5D6D5C0C1C0D2D3D2B0B1B0FFFFFFFFFFFFFFFFFFFFFFFFC7
          C7C7D4D4D4FFFFFFFFFFFFFFFFFFFFFFFFCCCDCCAFAFAFBDBEBDDDDDDDFFFFFF
          FFFFFFFFFFFFFFFFFFB8B9B8C5C6C5B0B1B0ECECECFFFFFFFFFFFFFFFFFFFFFF
          FF9C9D9CCCCDCCA3A3A3F8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB5B6B5F4F4F4FFFFFFFFFFFF
          FFFFFFFFFFFFE2E2E2C5C5C5D2D2D2FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFC0C1
          C0919291F2F2F2FFFFFFFFFFFFFFFFFFFFFFFFEDEDEDC2C2C2D9D9D9FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFA7A7A7E5E6E5FFFFFFFFFFFFFFFFFFFFFFFFD3D4D3
          B4B4B4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBEBEBFBFBFBFFFFFFFFFFFFFFFF
          FFFFFFFFF2F3F2C1C1C1C7C7C7F9F9F9FFFFFFFFFFFFFFFFFFFFFFFFF7F7F7C4
          C4C4D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8E8E8C3C4C3CACACAFBFBFB
          FFFFFFFFFFFFFFFFFFFFFFFFF9F9F9C3C4C3C7C7C7FAFAFAFFFFFFFFFFFFFFFF
          FFFFFFFFEBEBEBC2C3C2D3D4D3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFBDBDBDC3C3C3FFFFFFD3D3D3FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFDCDCDCC2C3C2EAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFAFA
          FAC9C9C9D2D3D2FFFFFFFFFFFFFFFFFFFFFFFFE7E7E7E8E8E8F5F6F5D9D9D9FF
          FFFFFFFFFFFFFFFFFFFFFFEDEDEDF1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFAFAFA
          C6C6C6C8C8C8FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFF3F3F3C2C3C2D5D6D5FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFEBEBEBC0C0C0DBDBDBFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          B0B1B0F4F4F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFE6E6E6B7B8B7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA1A1A1E4E4E4FFFFFF
          FFFFFFFFFFFFFFFFFFD1D1D1AFB0AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6D7
          D6F2F3F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD3D4D3A4A5A4
          C8C9C89B9C9BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEDEDEE6E6E6FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFDADADAFAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFBFBFBFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFD3D3D3F2F2F2FFFFFFFFFFFFFFFFFFFFFFFFE9E9E9D9DAD9FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFDBDBDBF4F4F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFEFEC5C6C5AEAEAEEEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFE2E2E2E9E9E9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFAFAFAF1F1F1EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDFAFAFA
          FFFFFFFFFFFFFFFFFFFFFFFFF5F6F5EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDF6
          F6F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0F0F0E5E6E5E6E6E6E6E6E6E6E6E6E6
          E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E5E6E5
          DEDEDEECECECFFFFFFFFFFFFFFFFFFFFFFFFF9F9F9EDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDF4F4F4FFFFFFFFFFFFFFFFFFFFFFFFFAFAFAEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDF2F3F2FFFFFFFFFFFFFFFFFFFFFFFFFBFBFBEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED
          EDEDEDEDEDEDEDEDEDF2F2F2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFF6F6F6C6C6C69596957C7D7C7071706E6F6E6E6F6E6E6F6E6E6F6E6E
          6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E
          6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F
          6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E
          6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E
          6E6F6E6E6F6E6E6F6ED3D3D3FFFFFFFFFFFFFFFFFFFFFFFFB2B2B26E6F6E6E6F
          6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E
          6F6E6E6F6E6E6F6E6E6F6EB5B6B5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA7A7A769
          6A69696A69696A69696A69696A69696A69696A69696A69696A69696A69696A69
          696A69696A696768676768679A9A9AE7E7E7FFFFFFFFFFFFFFFFFFFFFFFFD1D1
          D16E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E
          6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6EA8A9A8FFFFFFFFFFFFFFFFFFFFFFFF
          D5D5D56E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F
          6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E9B9C9BFFFFFFFFFFFFFFFFFFFF
          FFFFE0E0E06E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E
          6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E6E6F6E969796FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFDFDFDBDBEBD7B7C7B67686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867D1D1D1FFFFFFFFFFFFFFFF
          FFFFFFFFADADAD67686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867B0B1B0FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFA4A4A4676867676867676867676867676867676867676867
          676867676867676867676867676867676867717271C3C4C3FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFCECECE67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867A3A3A3
          FFFFFFFFFFFFFFFFFFFFFFFFD2D3D26768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686794
          9594FFFFFFFFFFFFFFFFFFFFFFFFDEDEDE676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67909090FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6F6F690909067686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5A6A5676867676867676867
          676867676867676867676867676867676867676867676867686968A2A3A2EDED
          EDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE67686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D36768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867919291FFFFFFFFFFFFFFFFFFFFFFFFFAFAFA92
          9392676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          A5A6A56768676768676768676768676768676768676768676768676768676768
          67858685D9DAD9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCECECE676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867A4A4A4FFFFFFFFFFFFFFFF
          FFFFFFFFD3D3D367686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867969796FFFFFFFFFFFF
          FFFFFFFFFFFFDFDFDF6768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867919291FFFFFFFF
          FFFFFFFFFFFFFFFF9FA09F676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867D1D1D1FFFFFFFF
          FFFFFFFFFFFFFFFFAEAEAE676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867B2B2B2FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFA5A6A56768676768676768676768676768676768
          676768676768676C6D6CADADADF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D367686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867919291FFFFFFFFFFFFFFFFFFC9CAC9676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5A6A56768676768
          67676867676867676867676867676867959695E2E3E2FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D367
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DF67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867919291FFFFFFFFFFFFF4F4F4797A79
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFF
          AEAEAE6768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFA5A6A5676867676867676867676867676867878887C3C3C3FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFCECECE6768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867A4A4A4FFFFFFFF
          FFFFFFFFFFFFFFFFD3D3D3676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867969796FFFF
          FFFFFFFFFFFFFFFFFFFFDFDFDF67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867919291
          FFFFFFFFFFFFBEBEBE6768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867D1D1D1
          FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE6768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867676867676867B2
          B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5A6A5676867676867676867787978C3
          C3C3FDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D3676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF67686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867919291FFFFFFFFFFFF9393936768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE6768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA5A6A567
          6867676867989998F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECE
          CE67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFF
          D3D3D36768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867969796FFFFFFFFFFFFFFFFFFFF
          FFFFDFDFDF676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867919291FFFFFFFFFFFF7374
          7367686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867CECECEFFFFFFFFFFFFFFFF
          FFFFFFFFA9AAA967686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867ADADADFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF9E9F9E7B7C7BCECECEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFCBCBCB67686767686767686767686767686767686767
          68676768676768676768676768676768676768676768676768676768679E9F9E
          FFFFFFFFFFFFFFFFFFFFFFFFD1D1D16768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686790
          9090FFFFFFFFFFFFFFFFFFFFFFFFDDDDDD676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          678B8C8BFFFFFFFFFFFFB0B0B0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAE5E6E5FFFFFFFFFFFFFFFFFFFFFFFFD2D2D2A9AAA9AAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          A9AAA9D3D4D3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDEDEDEF4F4F4FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE4E4E4A9AAA9AAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAA9AAA9CCCCCCFFFFFFFFFFFFFFFFFFFFFFFFE7E7E7AAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAA9AAA9C4C4C4FFFFFFFFFFFFFFFFFFFFFFFFEDEDEDAAAAAA
          AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
          AAAAAAAAAAAAAAAAAAAAA9AAA9C2C2C2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFC9CAC9C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6
          C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5F4F4F4FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFE0E0E0C4C4C4C5C6C5C5C6C5C5C6C5C5C6C5C5C6
          C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C4C4C4E2
          E2E2FFFFFFFFFFFFFFFFFFFFFFFFDEDEDEC4C4C4C5C6C5C5C6C5C5C6C5C5C6C5
          C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6
          C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5
          C6C5C5C5C5CFCFCFE2E3E2F8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEDEDEDC5C5C5C5C6C5C5C6C5C5C6
          C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5
          C6C5C5C5C5DCDDDCFFFFFFFFFFFFFFFFFFFFFFFFEEEEEEC5C5C5C5C6C5C5C6C5
          C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6
          C5C5C6C5C5C5C5D7D7D7FFFFFFFFFFFFFFFFFFFFFFFFF3F3F3C5C6C5C5C6C5C5
          C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5C5C6C5
          C5C6C5C5C6C5C5C5C5D5D6D5FFFFFFFFFFFF6B6C6B6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867E1E1E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAAAAAA6768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867ADAEADFFFFFFFFFFFFFFFFFFFFFFFFA5A6A5676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          68676768676768676768676768676768676768676869687A7B7AA2A3A2E1E1E1
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCCCC
          CC67686767686767686767686767686767686767686767686767686767686767
          68676768676768676768676768676768679FA09FFFFFFFFFFFFFFFFFFFFFFFFF
          D1D1D16768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867919191FFFFFFFFFFFFFFFFFFFF
          FFFFDDDDDD676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768678C8D8CFFFFFFFFFFFF7273
          7267686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867E2E2E2FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFAEAEAE67686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867B2B2B2FFFFFFFFFFFF
          FFFFFFFFFFFFA9AAA96768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676C6D6CACACACF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFCECECE67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867A4A4A4
          FFFFFFFFFFFFFFFFFFFFFFFFD3D3D36768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686796
          9796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67919291FFFFFFFFFFFF72737267686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867E2E2E2
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFA9AAA96768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867858685E8E8
          E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE67686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D36768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867919291FFFFFFFFFFFF72737267686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFA9AA
          A967686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867797A79ECECECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCECECE676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867A4A4A4FFFFFFFFFFFFFFFF
          FFFFFFFFD3D3D367686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867969796FFFFFFFFFFFF
          FFFFFFFFFFFFDFDFDF6768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867919291FFFFFFFF
          FFFF727372676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867E2E2E2FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFAEAEAE676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867B2B2B2FFFF
          FFFFFFFFFFFFFFFFFFFFA9AAA967686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867959695FDFDFDFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D367686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867919291FFFFFFFFFFFF727372676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAEAEAE676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFA9AAA967686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867BFC0BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D367
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDF
          DF67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867919291FFFFFFFFFFFF727372676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          AEAEAE6768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFF
          FFFFA9AAA9676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          68676768676768676768676768676768676768677A7B7AF9F9F9FFFFFFFFFFFF
          FFFFFFFFFFFFCECECE6768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867A4A4A4FFFFFFFF
          FFFFFFFFFFFFFFFFD3D3D3676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867969796FFFF
          FFFFFFFFFFFFFFFFFFFFDFDFDF67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867919291
          FFFFFFFFFFFF7273726768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867E2E2E2FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE6768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867676867676867B2
          B2B2FFFFFFFFFFFFFFFFFFFFFFFFA9AAA9676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867D3D3D3FFFFFFFFFFFFFFFFFFFFFFFFCECECE6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFFD3D3D3676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFDFDFDF67686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867919291FFFFFFFFFFFF7172716768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAEAEAE6768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFA9AAA9676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867ABACABFFFFFFFFFFFFFFFFFFFFFFFFCECE
          CE67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867A4A4A4FFFFFFFFFFFFFFFFFFFFFFFF
          D3D3D36768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867969796FFFFFFFFFFFFFFFFFFFF
          FFFFDFDFDF676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867919291FFFFFFFFFFFF6D6E
          6D67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867E1E1E1FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFABACAB67686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867AFAFAFFFFFFFFFFFFF
          FFFFFFFFFFFFA6A7A66768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867909190FFFF
          FFFFFFFFFFFFFFFFFFFFCCCDCC67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867A1A1A1
          FFFFFFFFFFFFFFFFFFFFFFFFD1D1D16768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686793
          9393FFFFFFFFFFFFFFFFFFFFFFFFDEDEDE676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          678D8E8DFFFFFFFFFFFFDBDBDBD8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8F7F7F7
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEAEAEAD8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8EBEBEBFFFFFFFFFFFFFFFFFFFFFFFFE9E9E9D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8E1E1E1FFFFFFFFFFFFFFFFFFFFFFFFF2F3F2D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8E7E7E7FFFFFFFFFFFFFFFFFFFFFFFFF4F4F4D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8E4E4E4FFFFFFFFFFFFFFFFFFFFFFFFF7F7F7D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8D8
          D8D8D8D8D8D8D8D8D8D8D8D8D8E2E3E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF9FA09F9797979798979798979798979798979798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897979897979897
          9798979798979798979798979798979798979798979798979798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897969796DFE0DF
          FFFFFFFFFFFFFFFFFFFFFFFFC8C8C89596959798979798979798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897979897979897
          9798979798979798979798979798979798979798979798979798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897979897979897
          969796B2B3B2FFFFFFFFFFFFFFFFFFFFFFFFDEDEDE9697969798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897979897979897
          9798979798979798979798979798979798979798979798979798979798979798
          9797989797989797989797989797989797989797989797989797989797989797
          9897979897979897979897979897979897979897979897979897979897979897
          979897979897969796B4B5B4FFFFFFFFFFFF7677766768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867CFCFCFFFFFFFFFFFFFFFFFFFFFFFFFAAAAAA6768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867969796FFFFFFFFFFFFFFFFFFFFFFFFCCCC
          CC67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867949494FFFFFFFFFFFF9697
          9667686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867D1D1D1FFFFFFFFFFFFFFFF
          FFFFFFFFAEAEAE67686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867676867676867676867676867676867676867BABBBAFFFF
          FFFFFFFFFFFFFFFFFFFFCECECE67686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67A7A7A7FFFFFFFFFFFFC8C8C867686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          676768676A6B6AE7E7E7FFFFFFFFFFFFFFFFFFFFFFFFCECECE67686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867CBCBCBFFFFFFFFFFFFFBFBFB82838267686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE67
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867A3A4A3FFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFCECECE676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867858685FCFCFCFFFFFFFF
          FFFFFFFFFFD5D5D5676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867D1D1D1FFFFFFFF
          FFFFFFFFFFFFFFFFAEAEAE676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          67676867676867676867676867676867676867676867676867747474EEEEEEFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867D7D7D7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFAFAF676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867BDBEBDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867B2B2B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFA1A1A16768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867D1D1D1FFFFFFFFFFFFFFFFFFFFFFFF
          AEAEAE6768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867A2A3A2FDFDFDFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFCECECE6768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867A6A6A6FFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFD9FA09F6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867D1D1D1
          FFFFFFFFFFFFFFFFFFFFFFFFAEAEAE6768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          68676768676768676768676768676768676768676B6C6BB6B7B6FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCECECE6768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867A5A6A5
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFCFD0CF8A8A8A67686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          676867676867676867D0D0D0FFFFFFFFFFFFFFFFFFFFFFFFACACAC6768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867939393
          E0E0E0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCDCD
          CD67686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768676768676768676768676768676768676768676768676768676768676768
          6767686767686767686767686767686767686767686767686767686767686767
          6867676867676867676867676867676867676867676867676867676867676867
          6768678B8C8BD1D1D1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6D6D6A6A7A68B8C8B7E7F7E78
          7978797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79
          797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A
          79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A7979
          7A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79
          797A79797A79797A79797A79797A79797A79787978D6D7D6FFFFFFFFFFFFFFFF
          FFFFFFFFB7B8B7787978797A79797A79797A79797A79797A79797A79797A7979
          7A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79
          797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A
          79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A7979
          7A79797A79797A79797A79797A79797A79797A79797A79797A797879787F807F
          909190B0B0B0DADADAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFD4D4D4787978797A79797A79797A79797A79797A7979
          7A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79
          797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A
          79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A7979
          7A79797A79797A79797A79797A79797A79797A79797A79797A79797A79797A79
          7879787E7F7E8B8C8BA8A9A8D9DAD9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        mmHeight = 20902
        mmLeft = 2381
        mmTop = 2381
        mmWidth = 50536
        BandType = 0
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170657
        mmTop = 4498
        mmWidth = 8731
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 179917
        mmTop = 4498
        mmWidth = 14023
        BandType = 0
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Hora - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170657
        mmTop = 11377
        mmWidth = 8996
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 179917
        mmTop = 11377
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel14: TppLabel
        UserName = 'Label14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'P'#225'gina - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170392
        mmTop = 17992
        mmWidth = 11906
        BandType = 0
      end
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtPageNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 182827
        mmTop = 17992
        mmWidth = 1588
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 5292
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'NOMECOLABORADOR'
        DataPipeline = ppbdDespesasGeral
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppbdDespesasGeral'
        mmHeight = 3175
        mmLeft = 2646
        mmTop = 1058
        mmWidth = 96838
        BandType = 4
      end
      object ppDBText11: TppDBText
        UserName = 'DBText101'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'COMISSAO'
        DataPipeline = ppbdDespesasGeral
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppbdDespesasGeral'
        mmHeight = 3175
        mmLeft = 139700
        mmTop = 1058
        mmWidth = 26723
        BandType = 4
      end
      object ppDBText12: TppDBText
        UserName = 'DBText12'
        HyperlinkColor = clBlue
        AutoSize = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Color = clSilver
        DataField = 'TOTAL'
        DataPipeline = ppbdDespesasGeral
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        DataPipelineName = 'ppbdDespesasGeral'
        mmHeight = 3387
        mmLeft = 186034
        mmTop = 1058
        mmWidth = 9229
        BandType = 4
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DESPESAS'
        DataPipeline = ppbdDespesasGeral
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppbdDespesasGeral'
        mmHeight = 3175
        mmLeft = 102129
        mmTop = 1323
        mmWidth = 26723
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 6085
      mmPrintPosition = 0
      object ppLabel15: TppLabel
        UserName = 'Label401'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'CRM Intelligence Services LTDA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAppWorkSpace
        Font.Name = 'verdana'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 2910
        mmLeft = 0
        mmTop = 2646
        mmWidth = 197380
        BandType = 8
      end
    end
    object ppGroup1: TppGroup
      BreakName = 'NOMEFILIAL'
      DataPipeline = ppbdDespesasGeral
      OutlineSettings.CreateNode = True
      NewPage = True
      NewFile = False
      StartOnOddPage = False
      UserName = 'Group1'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppbdDespesasGeral'
      object ppGroupHeaderBand1: TppGroupHeaderBand
        BeforeGenerate = ppGroupHeaderBand1BeforeGenerate
        mmBottomOffset = 0
        mmHeight = 29633
        mmPrintPosition = 0
        object ppLabel2: TppLabel
          UserName = 'Label2'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Colaborador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 2646
          mmTop = 24606
          mmWidth = 19050
          BandType = 3
          GroupNo = 0
        end
        object ppLine1: TppLine
          UserName = 'Line1'
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Weight = 0.750000000000000000
          mmHeight = 265
          mmLeft = 1323
          mmTop = 28310
          mmWidth = 195527
          BandType = 3
          GroupNo = 0
        end
        object ppLabel17: TppLabel
          UserName = 'Label17'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Comiss'#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 3440
          mmLeft = 141023
          mmTop = 24606
          mmWidth = 25400
          BandType = 3
          GroupNo = 0
        end
        object ppLabel18: TppLabel
          UserName = 'Label18'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          mmHeight = 3387
          mmLeft = 188648
          mmTop = 24606
          mmWidth = 6731
          BandType = 3
          GroupNo = 0
        end
        object ppShape2: TppShape
          UserName = 'Shape2'
          Brush.Style = bsClear
          mmHeight = 9790
          mmLeft = 0
          mmTop = 4763
          mmWidth = 47890
          BandType = 3
          GroupNo = 0
        end
        object ppLabel19: TppLabel
          UserName = 'Label19'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Per'#237'odo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 10
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 4191
          mmLeft = 1323
          mmTop = 2381
          mmWidth = 15610
          BandType = 3
          GroupNo = 0
        end
        object pplbPeriodo: TppLabel
          UserName = 'Label201'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = '00/00/0000 '#224' 00/00/00000'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = []
          mmHeight = 3598
          mmLeft = 2381
          mmTop = 8202
          mmWidth = 43127
          BandType = 3
          GroupNo = 0
        end
        object ppShape5: TppShape
          UserName = 'Shape5'
          Brush.Style = bsClear
          mmHeight = 9790
          mmLeft = 50271
          mmTop = 4763
          mmWidth = 86254
          BandType = 3
          GroupNo = 0
        end
        object ppLabel20: TppLabel
          UserName = 'Label20'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Filial'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 10
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 4191
          mmLeft = 51594
          mmTop = 2381
          mmWidth = 10583
          BandType = 3
          GroupNo = 0
        end
        object ppDBText13: TppDBText
          UserName = 'DBText13'
          HyperlinkColor = clBlue
          AutoSize = True
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Color = clSilver
          DataField = 'NOMEFILIAL'
          DataPipeline = ppbdDespesasGeral
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = [fsBold]
          DataPipelineName = 'ppbdDespesasGeral'
          mmHeight = 3810
          mmLeft = 52917
          mmTop = 8202
          mmWidth = 19389
          BandType = 3
          GroupNo = 0
        end
        object ppLabel3: TppLabel
          UserName = 'Label3'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Despesas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 3440
          mmLeft = 111390
          mmTop = 24606
          mmWidth = 17463
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand1: TppGroupFooterBand
        HideWhenOneDetail = False
        mmBottomOffset = 0
        mmHeight = 20638
        mmPrintPosition = 0
        object ppShape6: TppShape
          UserName = 'Shape6'
          Brush.Style = bsClear
          mmHeight = 9790
          mmLeft = 83344
          mmTop = 8467
          mmWidth = 37571
          BandType = 5
          GroupNo = 0
        end
        object ppShape3: TppShape
          UserName = 'Shape3'
          Brush.Style = bsClear
          mmHeight = 9790
          mmLeft = 123296
          mmTop = 8467
          mmWidth = 37571
          BandType = 5
          GroupNo = 0
        end
        object ppShape1: TppShape
          UserName = 'Shape1'
          Brush.Style = bsClear
          mmHeight = 9790
          mmLeft = 163248
          mmTop = 8467
          mmWidth = 34396
          BandType = 5
          GroupNo = 0
        end
        object ppLabel21: TppLabel
          UserName = 'Label21'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Total Filial'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 10
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 4233
          mmLeft = 164571
          mmTop = 6085
          mmWidth = 22225
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc8: TppDBCalc
          UserName = 'DBCalc8'
          HyperlinkColor = clBlue
          AutoSize = True
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Color = clSilver
          DataField = 'TOTAL'
          DataPipeline = ppbdDespesasGeral
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taCentered
          DataPipelineName = 'ppbdDespesasGeral'
          mmHeight = 3387
          mmLeft = 170476
          mmTop = 12435
          mmWidth = 19939
          BandType = 5
          GroupNo = 0
        end
        object ppLabel4: TppLabel
          UserName = 'Label4'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Total Comiss'#245'es'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 10
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 4233
          mmLeft = 124884
          mmTop = 6085
          mmWidth = 30163
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc1: TppDBCalc
          UserName = 'DBCalc1'
          HyperlinkColor = clBlue
          AutoSize = True
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'COMISSAO'
          DataPipeline = ppbdDespesasGeral
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taCentered
          DataPipelineName = 'ppbdDespesasGeral'
          mmHeight = 3387
          mmLeft = 128910
          mmTop = 12435
          mmWidth = 26077
          BandType = 5
          GroupNo = 0
        end
        object ppLabel5: TppLabel
          UserName = 'Label5'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'Total Despesas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 10
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 4233
          mmLeft = 84931
          mmTop = 6085
          mmWidth = 28046
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc2: TppDBCalc
          UserName = 'DBCalc2'
          HyperlinkColor = clBlue
          AutoSize = True
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'DESPESAS'
          DataPipeline = ppbdDespesasGeral
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taCentered
          DataPipelineName = 'ppbdDespesasGeral'
          mmHeight = 3387
          mmLeft = 89091
          mmTop = 12435
          mmWidth = 26077
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppbdDespesasGeral: TppBDEPipeline
    DataSource = dsRelDespesaGeral
    UserName = 'bdDespesasGeral'
    Left = 270
    Top = 472
  end
end

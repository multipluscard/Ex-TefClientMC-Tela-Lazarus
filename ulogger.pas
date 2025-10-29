unit uLogger;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;

type
  TLogger = class
  public
    class procedure Log(const AMensagem: string);
  end;
implementation

uses
  FileUtil, DateUtils;

var
  // Diretório onde os logs serão salvos
  LogDirectory: string = '';
  // Caminho completo do arquivo de log
  LogFile: string = '';

procedure InicializarLogger;
begin
  // Define o diretório "Logs" dentro da pasta do executável
  LogDirectory := ExtractFilePath(ParamStr(0)) + 'Logs' + DirectorySeparator;

  // Cria o diretório se não existir
  if not DirectoryExists(LogDirectory) then
    CreateDir(LogDirectory);

  // Define o nome do arquivo com a data atual
  LogFile := LogDirectory + 'Log_exemplo_' + FormatDateTime('ddmmyyyy', Now) + '.txt';
end;

class procedure TLogger.Log(const AMensagem: string);
var
  logMessage: string;
  logFileHandle: TextFile;
begin
  // Garante que o caminho e nome do log estejam definidos
  if not DirectoryExists(LogDirectory) or (LogFile = '') then
  InicializarLogger;

  // Monta a mensagem do log com data e hora
  logMessage := FormatDateTime('dd/mm/yyyy hh:nn:ss.zzz', Now) + ' - ' + AMensagem;

  try
    // Abre o arquivo para anexar (append)
    AssignFile(logFileHandle, LogFile);
    if FileExists(LogFile) then
      Append(logFileHandle)
    else
      Rewrite(logFileHandle);

    // Escreve a mensagem e fecha o arquivo
    WriteLn(logFileHandle, logMessage);
    CloseFile(logFileHandle);
  except
    on E: Exception do
      WriteLn('Erro ao gravar log: ' + E.Message); // Exibe no console
  end;
end;

end.


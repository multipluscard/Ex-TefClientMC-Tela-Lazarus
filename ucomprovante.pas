unit uComprovante;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TFormComprovante }

  TFormComprovante = class(TForm)
    memoMensagem: TMemo;
  private

  public
    procedure MostrarMensagem(const msg: string);

  end;

var
  FormComprovante: TFormComprovante;

implementation

{$R *.lfm}

procedure TFormComprovante.MostrarMensagem(const msg: string);
begin
  memoMensagem.Text := msg;
end;

end.


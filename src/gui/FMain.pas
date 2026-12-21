(* GPL > 3.0
Copyright (C) 1996-2026 eIrOcA Enrico Croce & Simona Burzio

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
*)
(*
 @author(Enrico Croce)
*)
unit FMain;

{$MODE DELPHI}{$H+}

interface

uses
  uLand, uIFS, uLeaf, uDLA, uBrownian,
  SysUtils, Graphics,
  Forms, Menus, Controls, StdCtrls, Classes, Dialogs, ExtCtrls,
  uGraph;

type

  { TfmMain }

  TfmMain = class(TForm)
    dlSave: TSaveDialog;
    iImg: TImage;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    miSave: TMenuItem;
    N1: TMenuItem;
    Exit1: TMenuItem;
    Land11: TMenuItem;
    Land21: TMenuItem;
    Regenerate1: TMenuItem;
    Draw2D1: TMenuItem;
    Draw3D1: TMenuItem;
    DrawLand1: TMenuItem;
    Configure1: TMenuItem;
    Other1: TMenuItem;
    Forest: TMenuItem;
    Leaf: TMenuItem;
    Tree: TMenuItem;
    DLAClear: TMenuItem;
    DLA2: TMenuItem;
    DLAPoints: TMenuItem;
    DLAAggregate: TMenuItem;
    DLAShoot: TMenuItem;
    DLAHoles: TMenuItem;
    BrownMotion2D: TMenuItem;
    BrownMotion1D: TMenuItem;
    N2: TMenuItem;
    About1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure miSaveClick(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Regenerate1Click(Sender: TObject);
    procedure Draw2D1Click(Sender: TObject);
    procedure Draw3D1Click(Sender: TObject);
    procedure DrawLand1Click(Sender: TObject);
    procedure Configure1Click(Sender: TObject);
    procedure ForestClick(Sender: TObject);
    procedure LeafClick(Sender: TObject);
    procedure TreeClick(Sender: TObject);
    procedure DLAClearClick(Sender: TObject);
    procedure DLAPointsClick(Sender: TObject);
    procedure DLAAggregateClick(Sender: TObject);
    procedure DLAShootClick(Sender: TObject);
    procedure DLAHolesClick(Sender: TObject);
    procedure BrownMotion2DClick(Sender: TObject);
    procedure BrownMotion1DClick(Sender: TObject);
    procedure About1Click(Sender: TObject);
  private
    { Private declarations }
    land1: TLand1Graphic;
    land2: TLand2Graphic;
    dla: TDLAGraphic;
    procedure ShowImg(const b: TBitmap);
  public
    { Public declarations }
  end;

var
  fmMain: TfmMain;

implementation

uses
  FConf, FAboutGPL;

  {$R *.lfm}

procedure TfmMain.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TfmMain.FormCreate(Sender: TObject);
begin
  miSave.Enabled := False;
  land1 := TLand1Graphic.Create;
  land1.MakeMap;
  land2 := TLand2Graphic.Create;
  land2.MakeMap;
  dla := TDLAGraphic.Create(640, 480);
end;

procedure TfmMain.FormDestroy(Sender: TObject);
begin
  land1.Free;
  land2.Free;
  dla.Free;
end;

procedure TfmMain.ForestClick(Sender: TObject);
var
  f: TIFSGraphic;
begin
  f := TForestGraphic.Create(640, 480);
  f.Draw(40000);
  ShowImg(f.bitmap);
  f.Free;
end;

procedure TfmMain.LeafClick(Sender: TObject);
var
  f: TLeafGraphic;
begin
  f := TLeafGraphic.Create;
  f.Draw;
  ShowImg(f.bitmap);
  f.Free;
end;

procedure TfmMain.TreeClick(Sender: TObject);
var
  f: TTreeGraphic;
begin
  f := TTreeGraphic.Create;
  f.Draw;
  ShowImg(f.bitmap);
  f.Free;
end;

procedure TfmMain.Regenerate1Click(Sender: TObject);
begin
  land1.MakeMap;
end;

procedure TfmMain.BrownMotion1DClick(Sender: TObject);
var
  f: TBrownianMotionGraphic;
  i: integer;
begin
  f := TBrownianMotionGraphic.Create;
  for i := 0 to 2 do begin
    f.Draw1D(i, RGBToColor(i * 20 + 50, i * 20 + 50, i * 20 + 50));
  end;
  ShowImg(f.bitmap);
  f.Free;
  miSave.Enabled := True;
end;

procedure TfmMain.BrownMotion2DClick(Sender: TObject);
var
  f: TBrownianMotionGraphic;
begin
  f := TBrownianMotionGraphic.Create;
  f.Draw2D;
  ShowImg(f.bitmap);
  f.Free;
end;

procedure TfmMain.About1Click(Sender: TObject);
begin
  AboutGPL(Application.Title);
end;

procedure TfmMain.DLAPointsClick(Sender: TObject);
begin
  dla.AddPoints(10);
  ShowImg(dla.bitmap);
end;

procedure TfmMain.DLAAggregateClick(Sender: TObject);
begin
  dla.Aggregate;
  ShowImg(dla.bitmap);
end;

procedure TfmMain.DLAShootClick(Sender: TObject);
begin
  dla.Shoot(1000);
  ShowImg(dla.bitmap);
end;

procedure TfmMain.DLAHolesClick(Sender: TObject);
begin
  dla.CloseHoles;
  ShowImg(dla.bitmap);
end;

procedure TfmMain.Configure1Click(Sender: TObject);
begin
  if fmConf.ShowModal = mrOk then begin
    Application.ProcessMessages;
    try
      RandSeed := StrToIntDef(fmConf.iSeed.Text, 0);
      land2.ang := StrToIntDef(fmConf.iAngolo.Text, land2.ang);
      land2.df := StrToFloatDef(fmConf.iDistF.Text, land2.df);
      land2.lato := StrToIntDef(fmConf.iLato.Text, land2.lato);
      land2.altmax := StrToIntDef(fmConf.iAltMax.Text, land2.altmax);
      land2.livmare := StrToIntDef(fmConf.iAltezzaMare.Text, land2.livmare);
      land2.altz := StrToFloatDef(fmConf.iAltVista.Text, land2.altz);
      land2.dimen := StrToFloatDef(fmConf.iDimensione.Text, land2.dimen);
      land2.solx := StrToIntDef(fmConf.iDirSole.Text, land2.solx);
      land2.soly := StrToIntDef(fmConf.iAltSole.Text, land2.soly);
      land2.MakeMap;
    except
      On E: EConvertError do ;
    end;
  end;
end;

procedure TfmMain.DLAClearClick(Sender: TObject);
begin
  dla.Clear;
  iImg.Picture.Assign(dla.bitmap);
end;

procedure TfmMain.Draw2D1Click(Sender: TObject);
begin
  land1.Clear;
  land1.DrawMap2D;
  ShowImg(land1.bitmap);
end;

procedure TfmMain.Draw3D1Click(Sender: TObject);
begin
  land1.Clear;
  land1.DrawMap3D;
  ShowImg(land1.bitmap);
end;

procedure TfmMain.DrawLand1Click(Sender: TObject);
begin
  land2.DrawMap3D;
  ShowImg(land2.bitmap);
end;

procedure TfmMain.miSaveClick(Sender: TObject);
var
  path: string;
begin
  if dlSave.Execute then begin
    path := dlSave.FileName;
    iImg.Picture.SaveToFile(path);
  end;
end;

procedure TfmMain.ShowImg(const b: TBitmap);
begin
  iImg.Picture.Assign(b);
  miSave.Enabled := True;
end;

end.

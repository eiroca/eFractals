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
unit uGraph;

{$MODE DELPHI}{$H+}

interface

uses
  LCLIntf, LCLType,
  SysUtils, Classes, Graphics;

type

  TOffscreenGraphic = class
  public
    bitmap: TBitmap;
    bgColor: TColor;
  protected
    procedure fade(r1, g1, b1, r2, g2, b2: integer; var pal: array of TColor; min, max: integer);
    procedure DrawTriangle(const x1, y1, x2, y2, x3, y3: integer; const col: TColor);
  public
    constructor Create(w, h: integer);
    destructor Destroy; override;
    procedure Resize(w, h: integer);
    procedure Clear;
  end;

procedure RedGreenBlue(rgb: TColorRef; out R, G, B: byte);
function RGBToColor(R, G, B: byte): TColor;

implementation

procedure RedGreenBlue(rgb: TColorRef; out R, G, B: byte);
begin
  R := rgb and $000000ff;
  G := (rgb shr 8) and $000000ff;
  B := (rgb shr 16) and $000000ff;
end;

function RGBToColor(R, G, B: byte): TColor;
begin
  Result := (B shl 16) or (G shl 8) or R;
end;

constructor TOffscreenGraphic.Create(w, h: integer);
begin
  bgColor := 0;
  bitmap := nil;
  Resize(w, h);
  Clear;
end;

destructor TOffscreenGraphic.Destroy;
begin
  bitmap.Free;
end;

procedure TOffscreenGraphic.Resize(w, h: integer);
begin
  FreeAndNil(bitmap);
  bitmap := TBitmap.Create;
  bitmap.Width := w;
  bitmap.Height := h;
end;

procedure TOffscreenGraphic.Clear;
var
  r: TRect;
begin
  r.Left := 0;
  r.Top := 0;
  r.Right := bitmap.Width;
  r.Bottom := bitmap.Height;
  bitmap.Canvas.Brush.Color := bgColor;
  bitmap.Canvas.FillRect(r);
end;

procedure TOffscreenGraphic.fade(r1, g1, b1, r2, g2, b2: integer; var pal: array of TColor; min, max: integer);
var
  i: integer;
  sz: integer;
begin
  SZ := max - min;
  for i := 0 to sz do begin
    pal[min + i] := RGB(MulDiv((r2 - r1), i, SZ) + r1, MulDiv((g2 - g1), i, SZ) + g1, MulDiv((b2 - b1), i, SZ) + b1);
  end;
end;

procedure TOffscreenGraphic.DrawTriangle(const x1, y1, x2, y2, x3, y3: integer; const col: TColor);
var
  poly: array[0..2] of TPoint;
begin
  poly[0].x := x1;
  poly[0].y := y1;
  poly[1].x := x2;
  poly[1].y := y2;
  poly[2].x := x3;
  poly[2].y := y3;
  with bitmap.canvas do begin
    Brush.Color := col;
    Brush.Style := bsSolid;
    Pen.Color := Brush.Color;
    Pen.Style := psSolid;
    Pen.Width := 1;
    Polygon(poly);
  end;
end;

end.

unit FindSort;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils;

function SortArray(var CustomArray; LowIndex, ItemSize, L, R : Integer;
  CompareItems : TListSortCompare) : boolean;

implementation

resourcestring
  SStackOverflowQS = 'Stack Overflow in Quick Sort';

function SortArray(var CustomArray; LowIndex, ItemSize, L, R : Integer;
  CompareItems : TListSortCompare) : boolean;
var
  I, J, Level : Integer;
  P, T : Pointer;
  Base, Ip, Jp : ^Byte;
  Stack : array[1..64] of record Ls, Rs : Integer; end;

begin
  Result := False;
  if (ItemSize < 1) or (R < L) or not Assigned(CompareItems) then
    exit;
  Result := True;
  if R = L then
    exit;
  Result := False;
  GetMem(P, ItemSize);
  GetMem(T, ItemSize);
  try
    Base := @CustomArray;
    Dec(Base, LowIndex * ItemSize);
    Level := 1;
    Stack[Level].Ls := L;
    Stack[Level].Rs := R;
    repeat
      L := Stack[Level].Ls;
      R := Stack[Level].Rs;
      Dec(Level);
      repeat
        I := L;
        J := R;
        Move(Pointer(PtrUInt(Base) + PtrUInt(((L + R) div 2) * ItemSize))^, P^, ItemSize);
        repeat
          Ip := Base; Inc(Ip, I * ItemSize);
          Jp := Base; Inc(Jp, J * ItemSize);
          while CompareItems(Ip, P) < 0 do
          begin
            Inc(I);
            Inc(Ip, ItemSize);
          end;
          while CompareItems(Jp, P) > 0 do
          begin
            Dec(J);
            Dec(Jp, ItemSize);
          end;
          if I <= J then
          begin
            Move(Ip^, T^, ItemSize);
            Move(Jp^, Ip^, ItemSize);
            Move(T^, Jp^, ItemSize);
            Inc(I);
            Dec(J);
          end;
        until I > J;
        if I < R then
        begin
          Inc(Level);
          if Level > High(Stack) then
            raise Exception.Create(SStackOverflowQS);
          Stack[Level].Ls := I;
          Stack[Level].Rs := R;
        end;
        R := J;
      until L >= R;
    until Level = 0;
    Result := True;
  finally
    FreeMem(P);
    FreeMem(T);
  end;
end;

end.

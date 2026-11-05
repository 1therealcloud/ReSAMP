.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN7CMatrix10SetRotateXEf:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6dbbb0:near
extern unk_858b8c:byte
public _ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb
public loc_6dbc6b
public loc_6dbcc5
.text segment byte public use32 'CODE'
_ZN8CVehicle23SetTransmissionRotationEP7RwFrameff7CVectorb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6dbbb0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 054h
test eax, eax
je near ptr loc_6dbcc5
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
push 0
add eax, 010h
push eax
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 068h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fsub dword ptr [esp + 06Ch]
mov al, byte ptr [esp + 07Ch]
test al, al
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 074h]
mov dword ptr [esp + 4], ecx
fxch st(2)
mov dword ptr [esp + 8], edx
fsub dword ptr [esp + 078h]
fxch st(1)
fxch st(2)
fpatan
fxch st(1)
fxch st(1)
fchs
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 070h]
fabs
db 0DCh,0C0h ; fadd st(0), st(0)
fpatan
fstp dword ptr [esp + 06Ch]
je short loc_6dbc6b
fld dword ptr [esp + 068h]
fadd dword ptr ds:[_Pi]
fstp dword ptr [esp + 068h]
loc_6dbc6b:
mov eax, dword ptr [esp + 068h]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix10SetRotateXEf
mov ecx, dword ptr [esp + 06Ch]
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix7RotateYEf
fld dword ptr [esp + 03Ch]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
lea ecx, [esp + 0Ch]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 044h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6dbcc5:
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

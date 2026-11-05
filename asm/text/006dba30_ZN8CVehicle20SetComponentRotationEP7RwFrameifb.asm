.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix10SetRotateXEf:near
extern _ZN7CMatrix10SetRotateYEf:near
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrix7RotateXEf:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6dba30:near
public _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
public loc_6dbab7
public loc_6dbacf
public loc_6dbae7
public loc_6dbb32
public loc_6dbb47
public loc_6dbb59
public loc_6dbb97
.text segment byte public use32 'CODE'
_ZN8CVehicle20SetComponentRotationEP7RwFrameifb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6dba30
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 054h
test eax, eax
je near ptr loc_6dbb97
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
push 0
add eax, 010h
push eax
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 044h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov al, byte ptr [esp + 070h]
test al, al
mov eax, dword ptr [esp + 068h]
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
je short loc_6dbae7
cmp eax, 2
jne short loc_6dbab7
mov eax, dword ptr [esp + 06Ch]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix10SetRotateZEf
jmp near ptr loc_6dbb59
loc_6dbab7:
cmp eax, 1
jne short loc_6dbacf
mov ecx, dword ptr [esp + 06Ch]
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix10SetRotateYEf
jmp near ptr loc_6dbb59
loc_6dbacf:
test eax, eax
jne near ptr loc_6dbb59
mov edx, dword ptr [esp + 06Ch]
push edx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix10SetRotateXEf
jmp short loc_6dbb59
loc_6dbae7:
cmp eax, 2
fld dword ptr [esp + 044h]
fchs
fld dword ptr [esp + 040h]
fchs
fld dword ptr [esp + 03Ch]
fchs
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
fld dword ptr [esp + 040h]
fadd st(0), st(1)
fstp dword ptr [esp + 040h]
fstp st(0)
fld dword ptr [esp + 044h]
fadd st(0), st(1)
fstp dword ptr [esp + 044h]
fstp st(0)
jne short loc_6dbb32
mov eax, dword ptr [esp + 06Ch]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix7RotateZEf
jmp short loc_6dbb59
loc_6dbb32:
cmp eax, 1
jne short loc_6dbb47
mov ecx, dword ptr [esp + 06Ch]
push ecx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix7RotateYEf
jmp short loc_6dbb59
loc_6dbb47:
test eax, eax
jne short loc_6dbb59
mov edx, dword ptr [esp + 06Ch]
push edx
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrix7RotateXEf
loc_6dbb59:
fld dword ptr [esp + 03Ch]
lea ecx, [esp + 0Ch]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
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
loc_6dbb97:
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6af910:near
public CAutomobile__PopBoot
public loc_6af946
public loc_6afa06
.text segment byte public use32 'CODE'
CAutomobile__PopBoot:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6af910
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push esi
mov esi, ecx
push 1
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
sub eax, 0
je short loc_6af946
sub eax, 2
jne near ptr loc_6afa06
loc_6af946:
mov ecx, dword ptr [esi + 068Ch]
mov eax, dword ptr [esi + 05D0h]
add ecx, 010h
push 0
push ecx
lea ecx, [esp + 024h]
mov dword ptr [esi + 05DCh], eax
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
fld dword ptr [esi + 05DCh]
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 010h], edx
movzx edx, byte ptr [esi + 05DAh]
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + edx*4 + 4]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esp + 8]
push eax
push ecx
push edx
lea ecx, [esp + 028h]
mov dword ptr [esp + 078h], 0
call near ptr _ZN7CMatrix9SetRotateEfff
lea ecx, [esp + 01Ch]
fld dword ptr [esp + 04Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 054h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6afa06:
mov ecx, dword ptr [esp + 064h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

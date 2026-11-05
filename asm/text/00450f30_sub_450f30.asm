.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern unk_96ec80:byte
extern unk_96ed80:byte
extern unk_96ee80:byte
public sub_450f30
.text segment byte public use32 'CODE'
sub_450f30:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax*4 + unk_96ee80]
push 1
push 0
fstp dword ptr [esp + 8]
fld dword ptr [eax*4 + unk_96ed80]
mov ecx, dword ptr [esp + 8]
push 0
push 0
push 0
push 040400000h
push 1
sub esp, 0Ch
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax*4 + unk_96ec80]
mov edx, dword ptr [esp + 02Ch]
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
lea edx, [esp + 03Ch]
mov dword ptr [eax + 8], ecx
push edx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

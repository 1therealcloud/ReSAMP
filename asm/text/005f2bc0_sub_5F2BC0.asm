.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1600:near
extern sub_5f1750:near
extern sub_5f1fa0:near
public _sub_5F2BC0
.text segment byte public use32 'CODE'
_sub_5F2BC0:
mov ecx, dword ptr [esp + 8]
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
lea eax, [esp + 010h]
push eax
push ecx
push esi
call near ptr sub_5f1fa0
lea edx, [esp + 010h]
push edx
lea eax, [esp + 020h]
push eax
push esi
call near ptr sub_5f1600
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 064h]
push ecx
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 034h]
push ecx
call near ptr sub_5f1750
add esp, 028h
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

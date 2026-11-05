.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1450:near
extern sub_5f1600:near
extern sub_5f1750:near
extern sub_5f1fa0:near
public sub_5f3ac0
.text segment byte public use32 'CODE'
sub_5f3ac0:
sub esp, 080h
mov edx, dword ptr [esp + 088h]
push esi
mov esi, dword ptr [esp + 088h]
mov eax, dword ptr [esi + 8]
push edi
lea ecx, [esp + 028h]
push ecx
push edx
mov edi, eax
push edi
mov dword ptr [esp + 014h], eax
call near ptr sub_5f1fa0
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 038h]
push ecx
push edi
call near ptr sub_5f1600
lea edx, [esp + 030h]
push edx
lea eax, [esp + 074h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr sub_5f1750
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 084h]
push ecx
push esi
call near ptr sub_5f1450
add esp, 034h
pop edi
pop esi
add esp, 080h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

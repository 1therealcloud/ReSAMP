.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern gFireManager:byte
extern sub_5397f0:near
public sub_56b910
public loc_56b9af
.text segment byte public use32 'CODE'
sub_56b910:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
push 0
push 0
push 1
push 0
push 0
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 030h]
push 1
push 0
push eax
mov dword ptr [esp + 024h], ecx
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 020h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je short loc_56b9af
push 040000000h
lea eax, [esp + 4]
push eax
mov ecx, offset gFireManager
call near ptr sub_5397f0
test eax, eax
jne short loc_56b9af
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
push 1
push 064h
push 01B58h
push eax
mov eax, dword ptr [esp + 014h]
push 1
push 03F4CCCCDh
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
loc_56b9af:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

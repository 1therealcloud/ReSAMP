.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
public cProjectileInfo__createExplosion
public loc_737c27
public loc_737c31
public loc_737c45
public loc_737c57
public loc_737c7a
.text segment byte public use32 'CODE'
cProjectileInfo__createExplosion:
mov eax, dword ptr [esp + 8]
cmp eax, 010h
je short loc_737c45
cmp eax, 027h
je short loc_737c45
cmp eax, 012h
jne short loc_737c27
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov eax, esp
push 1
jmp short loc_737c57
loc_737c27:
cmp eax, 013h
je short loc_737c31
cmp eax, 014h
jne short loc_737c7a
loc_737c31:
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov eax, esp
push 2
jmp short loc_737c57
loc_737c45:
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov eax, esp
push 0
loc_737c57:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 024h]
push edx
push 0
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
loc_737c7a:
ret
db 090h,090h,090h,090h,090h
.text ends
end

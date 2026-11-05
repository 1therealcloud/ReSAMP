.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CBirds13HandleGunShotEPK7CVectorS2_:near
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_:near
public sub_73b300
.text segment byte public use32 'CODE'
sub_73b300:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
push esi
push edi
call near ptr _ZN6CBirds13HandleGunShotEPK7CVectorS2_
push esi
push edi
call near ptr _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 040h]
push 1
push eax
mov eax, dword ptr [esp + 044h]
push 0
push ecx
mov ecx, dword ptr [esp + 048h]
push edx
mov edx, dword ptr [esp + 048h]
push eax
mov eax, dword ptr [esp + 040h]
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
push eax
push ecx
push esi
push edi
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 040h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

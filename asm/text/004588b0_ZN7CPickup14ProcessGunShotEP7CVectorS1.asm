.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere:near
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN7CPickup6RemoveEv:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
public _ZN7CPickup14ProcessGunShotEP7CVectorS1_
public loc_4588e0
public loc_4588e3
public loc_458924
public loc_458927
public loc_45895c
.text segment byte public use32 'CODE'
_ZN7CPickup14ProcessGunShotEP7CVectorS1_:
mov eax, dword ptr [esp + 8]
sub esp, 034h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 03Ch]
push eax
push ecx
lea ecx, [esp + 020h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_45895c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4588e0
lea eax, [ecx + 030h]
jmp short loc_4588e3
loc_4588e0:
add eax, 4
loc_4588e3:
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 4]
push eax
lea ecx, [esp + 01Ch]
push ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], 040800000h
call near ptr _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere
add esp, 8
test al, al
je short loc_45895c
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_458924
lea eax, [ecx + 030h]
jmp short loc_458927
loc_458924:
add eax, 4
loc_458927:
mov ecx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 8
mov dword ptr [edx + 4], ecx
push 0
push 0
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
add esp, 028h
mov ecx, esi
call near ptr _ZN7CPickup6RemoveEv
loc_45895c:
pop esi
add esp, 034h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

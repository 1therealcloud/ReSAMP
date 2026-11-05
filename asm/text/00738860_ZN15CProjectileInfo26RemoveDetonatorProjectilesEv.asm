.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern unk_c891c8:byte
extern unk_c89648:byte
public _ZN15CProjectileInfo26RemoveDetonatorProjectilesEv
public loc_738870
public loc_73888c
public loc_73888f
public loc_7388d4
public loc_7388db
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo26RemoveDetonatorProjectilesEv:
push ebp
push esi
push edi
mov ebp, offset _ZN15CProjectileInfo15ms_apProjectileE
mov esi, offset unk_c891c8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_738870:
mov al, byte ptr [esi - 010h]
test al, al
je short loc_7388db
cmp dword ptr [esi - 020h], 027h
mov edi, dword ptr [ebp]
jne short loc_7388db
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_73888c
add eax, 030h
jmp short loc_73888f
loc_73888c:
lea eax, [edi + 4]
loc_73888f:
mov edx, dword ptr [eax]
push 0
push 0BF800000h
push 1
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esi - 01Ch]
push 0
push ecx
push 0
call near ptr _ZN10CExplosion12AddExplosionEP7CEntityS1_14eExplosionType7CVectorjhfh
mov ecx, dword ptr [esi]
add esp, 028h
test ecx, ecx
mov byte ptr [esi - 010h], 0
je short loc_7388d4
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi], 0
loc_7388d4:
or dword ptr [edi + 01Ch], 0800h
loc_7388db:
add esi, 024h
add ebp, 4
cmp esi, offset unk_c89648
jl short loc_738870
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h
.text ends
end

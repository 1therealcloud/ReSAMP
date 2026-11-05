.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
public _ZN7CWeapon10InitialiseE11eWeaponTypeiP4CPed
public loc_73b4c3
public loc_73b4e1
public loc_73b4e4
public loc_73b4fc
public loc_73b4ff
public loc_73b531
public loc_73b543
.text segment byte public use32 'CODE'
_ZN7CWeapon10InitialiseE11eWeaponTypeiP4CPed:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, ecx
xor ebx, ebx
cmp eax, 01869Fh
mov dword ptr [esi], edx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 0Ch], eax
jle short loc_73b4c3
mov eax, 01869Fh
loc_73b4c3:
cmp eax, ebx
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], ebx
je short loc_73b4ff
mov ecx, dword ptr [esp + 018h]
cmp ecx, ebx
je short loc_73b4e1
push edx
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
mov eax, dword ptr [esi]
push eax
jmp short loc_73b4e4
loc_73b4e1:
push 1
push edx
loc_73b4e4:
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
mov ecx, dword ptr [esi + 0Ch]
add esp, 8
cmp ecx, eax
jae short loc_73b4fc
mov dword ptr [esi + 8], ecx
jmp short loc_73b4ff
loc_73b4fc:
mov dword ptr [esi + 8], eax
loc_73b4ff:
mov ecx, dword ptr [esi]
push edi
push 1
push ecx
mov dword ptr [esi + 010h], ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [esi]
mov edi, dword ptr [eax + 0Ch]
push 1
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, dword ptr [eax + 010h]
add esp, 010h
cmp edi, -1
je short loc_73b531
mov ecx, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo6AddRefEv
loc_73b531:
cmp ebp, -1
pop edi
je short loc_73b543
mov ecx, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo6AddRefEv
loc_73b543:
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 015h], bl
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h
.text ends
end

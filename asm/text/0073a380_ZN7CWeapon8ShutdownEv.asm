.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
public _ZN7CWeapon8ShutdownEv
public loc_73a3a4
public loc_73a3c5
.text segment byte public use32 'CODE'
_ZN7CWeapon8ShutdownEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
cmp eax, -1
je short loc_73a3a4
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_73a3a4:
mov ecx, dword ptr [esi]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 010h]
add esp, 8
cmp eax, -1
je short loc_73a3c5
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_73a3c5:
xor eax, eax
mov dword ptr [esi], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 010h], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

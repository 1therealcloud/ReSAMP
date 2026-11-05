.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_PICKUP_ADRENALINE:byte
extern MI_PICKUP_BODYARMOUR:byte
extern MI_PICKUP_HEALTH:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN8CPickups14WeaponForModelEi
public loc_454b05
public loc_454b0b
public loc_454b12
public loc_454b18
public loc_454b35
.text segment byte public use32 'CODE'
_ZN8CPickups14WeaponForModelEi:
movzx ecx, word ptr ds:[MI_PICKUP_BODYARMOUR]
mov eax, dword ptr [esp + 4]
cmp eax, ecx
je short loc_454b05
movzx edx, word ptr ds:[MI_PICKUP_HEALTH]
cmp eax, edx
je short loc_454b12
movzx ecx, word ptr ds:[MI_PICKUP_ADRENALINE]
cmp eax, ecx
jne short loc_454b0b
loc_454b05:
mov eax, 030h
ret
loc_454b0b:
cmp eax, 0172h
jne short loc_454b18
loc_454b12:
mov eax, 02Fh
ret
loc_454b18:
cmp eax, -1
push esi
je short loc_454b35
mov esi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp al, 4
jne short loc_454b35
mov eax, dword ptr [esi + 024h]
pop esi
ret
loc_454b35:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

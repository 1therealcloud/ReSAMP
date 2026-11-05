.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CPostEffects14m_bNightVisionE:byte
extern _ZN12CPostEffects17m_bInfraredVisionE:byte
extern _ZN4CPed15AddGogglesModelEiPb:near
extern _ZN4CPed17RemoveWeaponModelEi:near
public _ZN4CPed12PutOnGogglesEv
public loc_5e3b0d
public loc_5e3b2c
public loc_5e3b31
public loc_5e3b58
public loc_5e3b59
.text segment byte public use32 'CODE'
_ZN4CPed12PutOnGogglesEv:
push esi
push edi
push 1
push 02Dh
mov edi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
imul eax, eax, 01Ch
lea esi, [eax + edi*1 + 05A0h]
add esp, 8
test esi, esi
je short loc_5e3b59
mov eax, dword ptr [esi]
cmp eax, 02Dh
je short loc_5e3b0d
cmp eax, 02Ch
jne short loc_5e3b59
loc_5e3b0d:
push ebx
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebx, dword ptr [eax + 0Ch]
mov eax, dword ptr [esi]
add esp, 8
cmp eax, 02Dh
mov ecx, edi
jne short loc_5e3b2c
push offset _ZN12CPostEffects17m_bInfraredVisionE
jmp short loc_5e3b31
loc_5e3b2c:
push offset _ZN12CPostEffects14m_bNightVisionE
loc_5e3b31:
push ebx
call near ptr _ZN4CPed15AddGogglesModelEiPb
mov byte ptr [esi + 015h], 1
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
lea edx, [ecx + edi*1 + 05A0h]
cmp esi, edx
jne short loc_5e3b58
push ebx
mov ecx, edi
call near ptr _ZN4CPed17RemoveWeaponModelEi
loc_5e3b58:
pop ebx
loc_5e3b59:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysicalC2Ev:near
extern _ZTV26CAEGlobalWeaponAudioEntity:byte
extern _Znwj:near
extern _eh_handler_5075b0:near
public _ZN26CAEGlobalWeaponAudioEntityC2Ev
public loc_507652
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntityC2Ev:
push -1
push offset _eh_handler_5075b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
xor ebx, ebx
push esi
mov esi, ecx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esp + 8], esi
mov dword ptr [esi + 084h], ebx
mov dword ptr [esi + 088h], ebx
mov dword ptr [esi + 08Ch], ebx
mov dword ptr [esi + 09Ch], ebx
mov byte ptr [esi + 07Eh], bl
mov dword ptr [esi + 090h], ebx
mov byte ptr [esi + 07Ch], bl
mov byte ptr [esi + 07Dh], bl
mov dword ptr [esi + 094h], ebx
mov dword ptr [esi + 098h], ebx
push 0138h
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esi], offset _ZTV26CAEGlobalWeaponAudioEntity
mov byte ptr [esi + 0A4h], bl
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 0Ch], eax
cmp eax, ebx
mov byte ptr [esp + 018h], 1
je short loc_507652
mov ecx, eax
call near ptr _ZN9CPhysicalC2Ev
mov dword ptr [esi + 0A0h], eax
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret
loc_507652:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 0A0h], ebx
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end

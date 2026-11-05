.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV26CAEGlobalWeaponAudioEntity:byte
extern _eh_handler_506c50:near
public _ZN26CAEGlobalWeaponAudioEntityD2Ev
public loc_506c8b
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntityD2Ev:
push -1
push offset _eh_handler_506c50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV26CAEGlobalWeaponAudioEntity
mov ecx, dword ptr [esi + 0A0h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_506c8b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_506c8b:
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

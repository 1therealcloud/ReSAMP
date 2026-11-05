.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
extern unk_969179:byte
public _ZN6CCheat12DrivebyCheatEv
public loc_439923
.text segment byte public use32 'CODE'
_ZN6CCheat12DrivebyCheatEv:
mov dl, byte ptr ds:[unk_969179]
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969179], al
je short loc_439923
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0610h]
add esp, 4
test ecx, ecx
jne short loc_439923
push 096h
push 01Ch
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 01Ch
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_439923:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
extern _ZN7CCamera22SetNewPlayerWeaponModeEsss:near
public _ZN10CPlayerPed23UpdateCameraWeaponModesEP4CPad
public loc_609857
public loc_60986a
public loc_60987d
public loc_609890
public loc_6098a3
public loc_6098b6
public loc_6098c4
public loc_6098dc
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23UpdateCameraWeaponModesEP4CPad:
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + ecx*1 + 05A0h]
lea eax, [ecx - 01Fh]
cmp eax, 0Ch
db 077h,06Dh ; ja 0x6098b6
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x6098dc]
dd offset loc_6098dc
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6098c4]
dd offset loc_6098c4
loc_609857:
push 0
push 0
push 8
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
ret 4
loc_60986a:
push 0
push 0
push 033h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
ret 4
loc_60987d:
push 0
push 0
push 7
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
ret 4
loc_609890:
push 0
push 0
push 022h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
ret 4
loc_6098a3:
push 0
push 0
push 02Eh
mov ecx, offset TheCamera
call near ptr _ZN7CCamera22SetNewPlayerWeaponModeEsss
ret 4
loc_6098b6:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
ret 4
nop
loc_6098c4:
dd offset loc_609890
dd offset loc_60987d
dd offset loc_609857
dd offset loc_60986a
dd offset loc_6098a3
dd offset loc_6098b6
loc_6098dc:
db 00h,05h,05h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end

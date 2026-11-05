.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
public _ZN6CCheat11MuscleCheatEv
public loc_439186
.text segment byte public use32 'CODE'
_ZN6CCheat11MuscleCheatEv:
push 0447A0000h
push 017h
call near ptr _ZN6CStats12SetStatValueEtf
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 0Ch
cmp ecx, 032h
je short loc_439186
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_439186:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

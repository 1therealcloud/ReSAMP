.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
public _Z13SetMuscleStatf
.text segment byte public use32 'CODE'
_Z13SetMuscleStatf:
mov eax, dword ptr [esp + 4]
push eax
push 017h
call near ptr _ZN6CStats12SetStatValueEtf
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
push 0
push ecx
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 010h
ret
db 090h,090h
.text ends
end

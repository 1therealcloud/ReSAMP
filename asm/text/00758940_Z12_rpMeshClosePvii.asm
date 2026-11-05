.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwFreeListDestroy:near
extern unk_c926f0:byte
extern unk_c9b8c4:byte
public _Z12_rpMeshClosePvii
public loc_758969
.text segment byte public use32 'CODE'
_Z12_rpMeshClosePvii:
mov eax, dword ptr ds:[unk_c9b8c4]
dec eax
mov dword ptr ds:[unk_c9b8c4], eax
jne short loc_758969
mov eax, dword ptr ds:[unk_c926f0]
test eax, eax
je short loc_758969
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c926f0], 0
loc_758969:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h
.text ends
end

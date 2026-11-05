.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshHeaderForAllMeshes:near
public _RpWorldSectorForAllMeshes
public loc_761c87
.text segment byte public use32 'CODE'
_RpWorldSectorForAllMeshes:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 078h]
test eax, eax
je short loc_761c87
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
push eax
call near ptr __rpMeshHeaderForAllMeshes
add esp, 0Ch
test eax, eax
je short loc_761c87
mov eax, esi
pop esi
ret
loc_761c87:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end

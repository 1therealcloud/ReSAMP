.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
extern __rpMeshSize:near
public _sizeSectorMesh
.text segment byte public use32 'CODE'
_sizeSectorMesh:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _RpWorldSectorGetWorld
push eax
mov eax, dword ptr [esi + 078h]
push eax
call near ptr __rpMeshSize
add esp, 0Ch
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

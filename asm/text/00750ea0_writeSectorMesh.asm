.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
extern __rpMeshWrite:near
public _writeSectorMesh
.text segment byte public use32 'CODE'
_writeSectorMesh:
push esi
mov esi, dword ptr [esp + 010h]
push esi
call near ptr _RpWorldSectorGetWorld
mov edx, dword ptr [esp + 0Ch]
lea ecx, [eax + 010h]
push ecx
push edx
push eax
mov eax, dword ptr [esi + 078h]
push eax
call near ptr __rpMeshWrite
add esp, 014h
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

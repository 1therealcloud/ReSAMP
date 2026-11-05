.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
extern __rpMeshRead:near
public _readSectorMesh
.text segment byte public use32 'CODE'
_readSectorMesh:
push esi
mov esi, dword ptr [esp + 010h]
push edi
push esi
call near ptr _RpWorldSectorGetWorld
mov edi, dword ptr [esp + 010h]
lea ecx, [eax + 010h]
push ecx
push eax
push edi
call near ptr __rpMeshRead
add esp, 010h
mov dword ptr [esi + 078h], eax
neg eax
sbb eax, eax
and eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

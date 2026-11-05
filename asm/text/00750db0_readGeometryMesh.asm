.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshRead:near
public _readGeometryMesh
.text segment byte public use32 'CODE'
_readGeometryMesh:
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [esi + 020h]
push eax
push esi
push edi
call near ptr __rpMeshRead
add esp, 0Ch
mov dword ptr [esi + 054h], eax
neg eax
sbb eax, eax
and eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

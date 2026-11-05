.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
public sub_707800
public loc_70783b
.text segment byte public use32 'CODE'
sub_707800:
mov eax, dword ptr ds:[TempBufferVerticesStored]
push esi
xor esi, esi
cmp eax, esi
je short loc_70783b
push 1
push esi
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_70783b
mov eax, dword ptr ds:[TempBufferIndicesStored]
push eax
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_70783b:
mov dword ptr ds:[TempBufferIndicesStored], esi
mov dword ptr ds:[TempBufferVerticesStored], esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

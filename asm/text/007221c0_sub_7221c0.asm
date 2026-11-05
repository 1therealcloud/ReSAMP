.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
public sub_7221c0
public loc_722204
public loc_722218
.text segment byte public use32 'CODE'
sub_7221c0:
mov eax, dword ptr ds:[TempBufferIndicesStored]
test eax, eax
je short loc_722218
call near ptr _Z10LittleTestv
mov eax, dword ptr ds:[TempBufferVerticesStored]
push 1
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_722204
mov ecx, dword ptr ds:[TempBufferIndicesStored]
push ecx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_722204:
mov dword ptr ds:[TempBufferVerticesStored], 0
mov dword ptr ds:[TempBufferIndicesStored], 0
loc_722218:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

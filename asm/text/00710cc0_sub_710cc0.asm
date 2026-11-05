.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferIndicesStored:byte
extern TempBufferRenderIndexList:byte
extern TempBufferVerticesStored:byte
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
public sub_710cc0
public loc_710ce8
public loc_710d38
public loc_710d4c
.text segment byte public use32 'CODE'
sub_710cc0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[TempBufferIndicesStored]
lea edx, [eax + ecx*1]
cmp edx, 01000h
mov ecx, dword ptr ds:[TempBufferVerticesStored]
jge short loc_710ce8
mov edx, dword ptr [esp + 8]
add edx, ecx
cmp edx, 0800h
jl short loc_710d4c
loc_710ce8:
test eax, eax
je short loc_710d4c
test ecx, ecx
je short loc_710d4c
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
call near ptr _Z10LittleTestv
mov ecx, dword ptr ds:[TempBufferVerticesStored]
push 018h
push 0
push ecx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 018h
test eax, eax
je short loc_710d38
mov edx, dword ptr ds:[TempBufferIndicesStored]
push edx
push offset TempBufferRenderIndexList
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_710d38:
mov dword ptr ds:[TempBufferVerticesStored], 0
mov dword ptr ds:[TempBufferIndicesStored], 0
loc_710d4c:
ret
db 090h,090h,090h
.text ends
end

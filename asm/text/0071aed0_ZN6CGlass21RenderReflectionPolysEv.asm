.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern gpShadowHeadLightsTex:byte
extern unk_c4d158:byte
extern unk_c5b158:byte
extern unk_c71b18:byte
extern unk_c71b1c:byte
public _ZN6CGlass21RenderReflectionPolysEv
public loc_71af4d
public loc_71af61
.text segment byte public use32 'CODE'
_ZN6CGlass21RenderReflectionPolysEv:
cmp dword ptr ds:[unk_c71b18], 0600h
je near ptr loc_71af61
mov eax, dword ptr ds:[gpShadowHeadLightsTex]
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[unk_c71b18]
push 1
push 0
add edx, 0FFFFFA00h
push edx
push offset unk_c5b158
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 028h
test eax, eax
je short loc_71af4d
mov eax, dword ptr ds:[unk_c71b1c]
add eax, 0FFFFF400h
push eax
push offset unk_c4d158
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_71af4d:
mov dword ptr ds:[unk_c71b18], 0600h
mov dword ptr ds:[unk_c71b1c], 0C00h
loc_71af61:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

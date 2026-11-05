.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _RwIm3DRenderPrimitive:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z9RwIm3DEndv:near
extern flags:byte
extern ltm:byte
extern unk_a9ae58:byte
extern unk_a9ae5c:byte
extern unk_a9ae6c:byte
public _Z9RenderEndv
public loc_4a163b
public loc_4a1659
.text segment byte public use32 'CODE'
_Z9RenderEndv:
mov eax, dword ptr ds:[unk_a9ae5c]
test eax, eax
je short loc_4a1659
mov ecx, dword ptr ds:[flags]
mov edx, dword ptr ds:[ltm]
push ecx
push edx
lea eax, [eax + eax*2]
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_4a163b
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_4a163b:
mov dword ptr ds:[unk_a9ae5c], 0
mov dword ptr ds:[unk_a9ae58], 0
mov dword ptr ds:[unk_a9ae6c], offset TempVertexBuffer
loc_4a1659:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

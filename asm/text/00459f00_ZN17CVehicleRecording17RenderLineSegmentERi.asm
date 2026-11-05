.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempBufferRenderIndexList:byte
extern TempVertexBuffer:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern unk_c4b95a:byte
public _ZN17CVehicleRecording17RenderLineSegmentERi
public loc_459f13
public loc_459f2e
public loc_459f61
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording17RenderLineSegmentERi:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi]
cmp ecx, 1
jle short loc_459f61
xor eax, eax
dec ecx
test ecx, ecx
jle short loc_459f2e
loc_459f13:
lea ecx, [eax + 1]
mov word ptr [eax*4 + TempBufferRenderIndexList], ax
mov word ptr [eax*4 + unk_c4b95a], cx
mov edx, dword ptr [esi]
inc eax
dec edx
cmp eax, edx
jl short loc_459f13
loc_459f2e:
mov eax, dword ptr [esi]
push 0
push 0
push eax
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_459f61
mov ecx, dword ptr [esi]
lea edx, [ecx + ecx*1 - 2]
push edx
push offset TempBufferRenderIndexList
push 1
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_459f61:
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z16RwIm3DRenderLineii:near
extern _Z9RwIm3DEndv:near
extern g_objSpace3DVertices:byte
extern unk_c3eff4:byte
extern unk_c3eff8:byte
extern unk_c3f008:byte
extern unk_c3f014:byte
extern unk_c3f018:byte
extern unk_c3f01c:byte
extern unk_c3f02c:byte
public _ZN6CLines20RenderLineNoClippingEffffffjj
public loc_6ff4ef
.text segment byte public use32 'CODE'
_ZN6CLines20RenderLineNoClippingEffffffjj:
mov eax, dword ptr [esp + 01Ch]
mov ecx, eax
shr eax, 8
shl ecx, 018h
or ecx, eax
mov eax, dword ptr [esp + 020h]
mov edx, eax
shl edx, 018h
shr eax, 8
or edx, eax
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c3f008], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[unk_c3f02c], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr ds:[g_objSpace3DVertices], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c3eff4], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr ds:[unk_c3eff8], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr ds:[unk_c3f014], eax
mov dword ptr ds:[unk_c3f018], ecx
mov dword ptr ds:[unk_c3f01c], edx
call near ptr _Z10LittleTestv
push 0
push 0
push 2
push offset g_objSpace3DVertices
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6ff4ef
push 1
push 0
call near ptr _Z16RwIm3DRenderLineii
add esp, 8
jmp near ptr _Z9RwIm3DEndv
loc_6ff4ef:
ret
.text ends
end

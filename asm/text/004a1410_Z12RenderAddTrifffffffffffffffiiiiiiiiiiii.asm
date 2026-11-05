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
extern unk_a9ae64:byte
extern unk_a9ae6c:byte
public _Z12RenderAddTrifffffffffffffffiiiiiiiiiiii
public loc_4a158b
public loc_4a15ab
public loc_4a15dd
public loc_4a15fb
.text segment byte public use32 'CODE'
_Z12RenderAddTrifffffffffffffffiiiiiiiiiiii:
mov eax, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 4]
fstp dword ptr [eax]
mov ecx, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 8]
mov eax, dword ptr [esp + 04Ch]
fstp dword ptr [ecx + 4]
mov edx, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 0Ch]
shl eax, 8
fstp dword ptr [edx + 8]
mov ecx, dword ptr ds:[unk_a9ae6c]
mov edx, dword ptr [esp + 040h]
fld dword ptr [esp + 014h]
or eax, edx
mov edx, dword ptr [esp + 044h]
shl eax, 8
or eax, edx
mov edx, dword ptr [esp + 048h]
shl eax, 8
or eax, edx
mov dword ptr [ecx + 018h], eax
mov eax, dword ptr ds:[unk_a9ae6c]
mov edx, dword ptr ds:[unk_a9ae58]
add eax, 024h
mov dword ptr ds:[unk_a9ae6c], eax
inc edx
mov dword ptr ds:[unk_a9ae58], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax], edx
mov eax, dword ptr ds:[unk_a9ae6c]
mov edx, dword ptr [esp + 05Ch]
fstp dword ptr [eax + 4]
mov eax, dword ptr [esp + 050h]
fld dword ptr [esp + 018h]
mov ecx, dword ptr ds:[unk_a9ae6c]
fstp dword ptr [ecx + 8]
shl edx, 8
or edx, eax
fld dword ptr [esp + 020h]
mov eax, dword ptr [esp + 054h]
shl edx, 8
or edx, eax
mov eax, dword ptr [esp + 058h]
shl edx, 8
or edx, eax
mov eax, dword ptr ds:[unk_a9ae6c]
mov dword ptr [eax + 018h], edx
mov eax, dword ptr ds:[unk_a9ae6c]
mov ecx, dword ptr ds:[unk_a9ae58]
add eax, 024h
inc ecx
mov dword ptr ds:[unk_a9ae58], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr ds:[unk_a9ae6c], eax
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_a9ae6c]
mov ecx, dword ptr [esp + 06Ch]
fstp dword ptr [edx + 4]
mov eax, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 024h]
fstp dword ptr [eax + 8]
mov eax, dword ptr [esp + 060h]
mov edx, dword ptr ds:[unk_a9ae6c]
shl ecx, 8
or ecx, eax
mov eax, dword ptr [esp + 064h]
shl ecx, 8
or ecx, eax
mov eax, dword ptr [esp + 068h]
shl ecx, 8
or ecx, eax
mov dword ptr [edx + 018h], ecx
mov edx, dword ptr ds:[unk_a9ae6c]
mov ecx, dword ptr ds:[unk_a9ae58]
mov eax, dword ptr ds:[unk_a9ae64]
add edx, 024h
inc ecx
mov dword ptr ds:[unk_a9ae6c], edx
mov dword ptr ds:[unk_a9ae58], ecx
test eax, eax
je short loc_4a158b
mov eax, dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
mov ecx, edx
mov dword ptr [ecx - 050h], eax
mov edx, dword ptr ds:[unk_a9ae6c]
fstp dword ptr [edx - 04Ch]
mov eax, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 030h]
fstp dword ptr [eax - 02Ch]
mov ecx, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 034h]
fstp dword ptr [ecx - 028h]
mov edx, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 038h]
fstp dword ptr [edx - 8]
mov eax, dword ptr ds:[unk_a9ae6c]
fld dword ptr [esp + 03Ch]
fstp dword ptr [eax - 4]
loc_4a158b:
mov eax, dword ptr ds:[unk_a9ae5c]
mov ecx, dword ptr ds:[unk_a9ae58]
inc eax
cmp ecx, 07FDh
mov dword ptr ds:[unk_a9ae5c], eax
jge short loc_4a15ab
cmp eax, 0FFFh
jl short loc_4a15fb
loc_4a15ab:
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
je short loc_4a15dd
push 3
call near ptr _RwIm3DRenderPrimitive
add esp, 4
call near ptr _Z9RwIm3DEndv
loc_4a15dd:
mov dword ptr ds:[unk_a9ae5c], 0
mov dword ptr ds:[unk_a9ae58], 0
mov dword ptr ds:[unk_a9ae6c], offset TempVertexBuffer
loc_4a15fb:
ret
db 090h,090h,090h,090h
.text ends
end

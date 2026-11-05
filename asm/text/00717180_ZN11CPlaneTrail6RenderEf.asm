.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern fOne:byte
extern unk_858ba8:byte
extern unk_858c54:byte
extern unk_858fc4:byte
extern unk_859928:byte
extern unk_8d5b98:byte
public _ZN11CPlaneTrail6RenderEf
public loc_7171c0
public loc_7171d8
public loc_7171ee
public loc_717211
public loc_71723d
public loc_7172ba
.text segment byte public use32 'CODE'
_ZN11CPlaneTrail6RenderEf:
sub esp, 8
fld dword ptr [esp + 0Ch]
push ebx
fmul dword ptr ds:[unk_858ba8]
push ebp
mov ebx, ecx
xor ebp, ebp
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 8], eax
je near ptr loc_7172ba
push esi
push edi
lea edi, [ebx + 8]
mov esi, offset TempVertexBuffer
add ebx, 0C0h
mov dword ptr [esp + 01Ch], 010h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7171c0:
mov ecx, dword ptr [ebx]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, ecx
cmp eax, 07530h
jbe short loc_7171d8
mov dword ptr [ebx], 0
jmp short loc_71723d
loc_7171d8:
test ecx, ecx
je short loc_71723d
test eax, eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
jge short loc_7171ee
fadd dword ptr ds:[unk_858c54]
loc_7171ee:
fsubr dword ptr ds:[unk_859928]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_717211
fstp st(0)
fld dword ptr ds:[fOne]
loc_717211:
fild dword ptr [esp + 010h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
shl eax, 018h
or eax, 0FFFFFFh
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [edi - 8]
mov dword ptr [esi], eax
mov ecx, dword ptr [edi - 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [edi]
mov dword ptr [esi + 8], edx
inc ebp
add esi, 024h
loc_71723d:
mov eax, dword ptr [esp + 01Ch]
add ebx, 4
add edi, 0Ch
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7171c0
cmp ebp, 1
pop edi
pop esi
jle short loc_7172ba
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
push 018h
push 0
push ebp
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 030h
test eax, eax
je short loc_7172ba
lea ecx, [ebp + ebp*1 - 2]
push ecx
push offset unk_8d5b98
push 1
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_7172ba:
pop ebp
pop ebx
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

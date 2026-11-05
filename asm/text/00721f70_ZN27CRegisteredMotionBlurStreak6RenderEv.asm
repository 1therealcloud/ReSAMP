.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern __ftol2:near
extern unk_859a3c:byte
extern unk_c7c628:byte
extern unk_c7c62c:byte
extern unk_c7c630:byte
extern unk_c7c640:byte
extern unk_c7c64c:byte
extern unk_c7c650:byte
extern unk_c7c654:byte
extern unk_c7c664:byte
extern unk_c7c670:byte
extern unk_c7c674:byte
extern unk_c7c678:byte
extern unk_c7c688:byte
extern unk_c7c694:byte
extern unk_c7c698:byte
extern unk_c7c69c:byte
extern unk_c7c6ac:byte
extern unk_c7c6b8:byte
public _ZN27CRegisteredMotionBlurStreak6RenderEv
public loc_721f90
public loc_722116
.text segment byte public use32 'CODE'
_ZN27CRegisteredMotionBlurStreak6RenderEv:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, ecx
xor eax, eax
push edi
mov dword ptr [esp + 010h], eax
lea edi, [esi + 0Ch]
mov ebp, 0AAh
jmp short loc_721f90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_721f90:
mov cl, byte ptr [esi + eax*1 + 050h]
test cl, cl
je near ptr loc_722116
mov cl, byte ptr [eax + esi*1 + 051h]
test cl, cl
je near ptr loc_722116
movzx ebx, byte ptr [esi + 7]
lea ecx, [ebp + 055h]
mov eax, 055555556h
imul ecx
mov eax, edx
shr eax, 01Fh
add edx, eax
imul edx, ebx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
mov eax, 055555556h
imul ebp
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
imul edx, ebx
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859a3c]
call near ptr __ftol2
movzx edx, byte ptr [esi + 4]
movzx ebx, byte ptr [esi + 5]
mov ecx, dword ptr [esp + 018h]
shl ecx, 8
or edx, ecx
shl edx, 8
or edx, ebx
movzx ebx, byte ptr [esi + 6]
shl edx, 8
or edx, ebx
mov dword ptr ds:[unk_c7c640], edx
movzx edx, byte ptr [esi + 4]
or edx, ecx
movzx ecx, byte ptr [esi + 5]
shl edx, 8
or edx, ecx
movzx ecx, byte ptr [esi + 6]
shl edx, 8
or edx, ecx
mov dword ptr ds:[unk_c7c664], edx
movzx edx, byte ptr [esi + 4]
movzx ecx, byte ptr [esi + 5]
shl eax, 8
or edx, eax
shl edx, 8
or edx, ecx
movzx ecx, byte ptr [esi + 6]
shl edx, 8
or edx, ecx
mov dword ptr ds:[unk_c7c688], edx
movzx edx, byte ptr [esi + 4]
movzx ecx, byte ptr [esi + 6]
or edx, eax
movzx eax, byte ptr [esi + 5]
shl edx, 8
or edx, eax
shl edx, 8
or edx, ecx
mov dword ptr ds:[unk_c7c6ac], edx
mov edx, dword ptr [edi - 4]
mov dword ptr ds:[unk_c7c628], edx
mov eax, dword ptr [edi]
mov dword ptr ds:[unk_c7c62c], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr ds:[unk_c7c630], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr ds:[unk_c7c64c], edx
mov eax, dword ptr [edi + 024h]
mov dword ptr ds:[unk_c7c650], eax
mov ecx, dword ptr [edi + 028h]
mov dword ptr ds:[unk_c7c654], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr ds:[unk_c7c670], edx
mov eax, dword ptr [edi + 0Ch]
mov dword ptr ds:[unk_c7c674], eax
mov ecx, dword ptr [edi + 010h]
mov dword ptr ds:[unk_c7c678], ecx
mov edx, dword ptr [edi + 02Ch]
mov dword ptr ds:[unk_c7c694], edx
mov eax, dword ptr [edi + 030h]
mov dword ptr ds:[unk_c7c698], eax
mov ecx, dword ptr [edi + 034h]
mov dword ptr ds:[unk_c7c69c], ecx
call near ptr _Z10LittleTestv
push 1
push 0
push 4
push offset unk_c7c628
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_722116
push 0Ch
push offset unk_c7c6b8
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_722116:
mov eax, dword ptr [esp + 010h]
inc eax
sub ebp, 055h
add edi, 0Ch
test ebp, ebp
mov dword ptr [esp + 010h], eax
jg near ptr loc_721f90
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _RwEngineInstance:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _texParticleskid:byte
extern fOne:byte
extern unk_858b1c:byte
extern unk_858cc8:byte
extern unk_858ee8:byte
extern unk_8729ac:byte
extern unk_8d5d78:byte
extern unk_8d5d7c:byte
extern unk_8d5d80:byte
extern unk_8d5d84:byte
extern unk_c4d95c:byte
extern unk_c799c8:byte
extern unk_c79bf4:byte
extern unk_c7c6f4:byte
public _ZN10CSkidmarks6RenderEv
public loc_7206a6
public loc_7206e1
public loc_7206e9
public loc_7206f4
public loc_720700
public loc_720706
public loc_72070a
public loc_720791
public loc_720796
public loc_7207e0
public loc_7207f9
public loc_7207fb
public loc_720895
public loc_7208d6
public loc_720920
.text segment byte public use32 'CODE'
_ZN10CSkidmarks6RenderEv:
sub esp, 020h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
push edi
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_texParticleskid]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
push 1
call dword ptr [ecx + 020h]
mov esi, offset unk_c79bf4
add esp, 030h
mov dword ptr [esp + 020h], esi
loc_7206a6:
mov bl, byte ptr [esi + 0Ah]
test bl, bl
mov byte ptr [esp + 013h], bl
db 0Fh,084h,021h,02h,00h,00h ; je 0x7208d6
mov bp, word ptr [esi + 8]
cmp bp, 1
db 0Fh,08Ch,013h,02h,00h,00h ; jl 0x7208d6
mov eax, dword ptr [esi + 4]
cmp eax, 3
mov byte ptr [esp + 014h], 0
mov byte ptr [esp + 015h], 0
mov byte ptr [esp + 016h], 0
db 077h,030h ; ja 0x72070a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x720920]
dd offset loc_720920
loc_7206e1:
mov edx, dword ptr ds:[unk_8d5d84]
jmp short loc_720706
loc_7206e9:
mov eax, dword ptr ds:[unk_8d5d80]
mov dword ptr [esp + 014h], eax
jmp short loc_72070a
loc_7206f4:
mov ecx, dword ptr ds:[unk_8d5d7c]
mov dword ptr [esp + 014h], ecx
jmp short loc_72070a
loc_720700:
mov edx, dword ptr ds:[unk_8d5d78]
loc_720706:
mov dword ptr [esp + 014h], edx
loc_72070a:
fld dword ptr ds:[fOne]
movzx eax, byte ptr [esp + 014h]
fsub dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858cc8]
fadd dword ptr ds:[unk_858ee8]
fild dword ptr [esp + 01Ch]
fmul st(0), st(1)
call near ptr __ftol2
movzx ecx, byte ptr [esp + 015h]
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esp + 014h], al
fild dword ptr [esp + 01Ch]
fmul st(0), st(1)
call near ptr __ftol2
movzx edx, byte ptr [esp + 016h]
mov dword ptr [esp + 01Ch], edx
mov byte ptr [esp + 015h], al
fild dword ptr [esp + 01Ch]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
cmp bl, 1
mov cl, al
je short loc_720791
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, dword ptr [esi - 4]
jb short loc_720791
mov edi, dword ptr [esi]
mov eax, edi
sub eax, edx
mov edx, dword ptr [esi - 4]
imul eax, eax, 0FFh
sub edi, edx
xor edx, edx
div edi
jmp short loc_720796
loc_720791:
mov eax, 0FFh
loc_720796:
movsx edx, bp
xor edi, edi
test edx, edx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], edi
jl near ptr loc_720895
movzx edx, byte ptr [esp + 015h]
movsx ebx, ax
movzx eax, byte ptr [esp + 014h]
mov dword ptr [esp + 024h], eax
movzx eax, cl
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
lea edx, [esi - 0144h]
add esi, -04Ch
mov eax, offset unk_c4d95c
jmp short loc_7207e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_7207e0:
cmp eax, offset unk_c4d95c
mov ebp, 080h
je short loc_7207f9
cmp edi, dword ptr [esp + 01Ch]
jne short loc_7207fb
cmp byte ptr [esp + 013h], 2
jne short loc_7207fb
loc_7207f9:
xor ebp, ebp
loc_7207fb:
fld dword ptr [esi - 040h]
movsx ecx, bp
fadd dword ptr [edx - 8]
mov ebp, dword ptr [esp + 024h]
imul ecx, ebx
fstp dword ptr [eax - 4]
fld dword ptr [esi]
fadd dword ptr [edx - 4]
fstp dword ptr [eax]
fld dword ptr [edx]
fadd dword ptr ds:[unk_858b1c]
sar ecx, 8
movsx ecx, cx
fst dword ptr [eax + 4]
fild dword ptr [esp + 018h]
shl ecx, 8
or ecx, ebp
fmul dword ptr ds:[unk_8729ac]
mov ebp, dword ptr [esp + 028h]
shl ecx, 8
or ecx, ebp
mov ebp, dword ptr [esp + 02Ch]
fst dword ptr [eax + 01Ch]
fld dword ptr [edx - 8]
shl ecx, 8
fsub dword ptr [esi - 040h]
or ecx, ebp
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], 0
mov dword ptr [eax + 038h], ecx
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [eax + 020h]
fld dword ptr [edx - 4]
inc edi
fsub dword ptr [esi]
mov dword ptr [eax + 03Ch], 03F800000h
add esi, 4
add eax, 048h
fstp dword ptr [eax - 024h]
add edx, 0Ch
cmp edi, ecx
fxch st(1)
fstp dword ptr [eax - 020h]
mov dword ptr [esp + 018h], edi
fstp dword ptr [eax - 8]
jle near ptr loc_7207e0
mov esi, dword ptr [esp + 020h]
loc_720895:
call near ptr _Z10LittleTestv
movsx ecx, word ptr [esi + 8]
push 1
push 0
lea edx, [ecx + ecx*1 + 2]
push edx
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_7208d6
movsx eax, word ptr [esi + 8]
lea eax, [eax + eax*2]
shl eax, 1
push eax
push offset unk_c799c8
push 3
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
call near ptr _Z9RwIm3DEndv
loc_7208d6:
add esi, 0158h
cmp esi, offset unk_c7c6f4
mov dword ptr [esp + 020h], esi
db 0Fh,08Ch,0BAh,0FDh,0FFh,0FFh ; jl 0x7206a6
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [eax + 020h]
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_720920:
dd offset loc_720700
dd offset loc_7206e9
dd offset loc_7206f4
dd offset loc_7206e1
.text ends
end

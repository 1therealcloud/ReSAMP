.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CFont__struc_C71AA0__operator_assign:near
extern _RwEngineInstance:byte
extern _ZN5CFont10ParseTokenEPcR5CRGBAhPc:near
extern _ZN5CFont20FindSubFontCharacterEch:near
extern _ZN5CFont4SizeE:byte
extern _ZN5CFont6SpriteE:byte
extern _ZN5CFont9PS2SymbolE:byte
extern _ZN5CFont9PrintCharEffs:near
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern _ZN9CSprite2d14SetRenderStateEv:near
extern _ZN9CSprite2d18RenderVertexBufferEv:near
extern fZero:byte
extern unk_85f100:byte
extern unk_c716a8:byte
extern unk_c716b0:byte
extern unk_c716e0:byte
extern unk_c71981:byte
extern unk_c71aa0:byte
extern unk_c71aa4:byte
extern unk_c71aa8:byte
extern unk_c71aac:byte
extern unk_c71ab0:byte
extern unk_c71ab4:byte
extern unk_c71ab5:byte
extern unk_c71ab6:byte
extern unk_c71ab7:byte
extern unk_c71ab8:byte
extern unk_c71abc:byte
extern unk_c71ac0:byte
extern unk_c71ac4:byte
extern unk_c71ac8:byte
extern unk_c71ac9:byte
extern unk_c71aca:byte
extern unk_c71acc:byte
extern unk_c71ace:byte
public _ZN5CFont16RenderFontBufferEv
public loc_7198d2
public loc_7198e0
public loc_7198e6
public loc_71993f
public loc_719950
public loc_71999e
public loc_7199a9
public loc_7199d3
public loc_7199db
public loc_7199e1
public loc_7199e7
public loc_719a14
public loc_719a21
public loc_719a42
public loc_719a6b
public loc_719a74
public loc_719a9f
public loc_719abb
public loc_719adc
public loc_719aee
public loc_719afa
public loc_719afe
public loc_719b18
public loc_719b25
public loc_719b26
public loc_719b3b
.text segment byte public use32 'CODE'
_ZN5CFont16RenderFontBufferEv:
mov eax, dword ptr ds:[unk_c716a8]
sub esp, 018h
cmp eax, offset unk_c716b0
je near ptr loc_719b3b
movsx ecx, word ptr ds:[unk_c71acc]
push ebx
lea ecx, [ecx*4 + _ZN5CFont6SpriteE]
call near ptr _ZN9CSprite2d14SetRenderStateEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
add esp, 8
push offset unk_c716b0
mov ecx, offset unk_c71aa0
call near ptr CFont__struc_C71AA0__operator_assign
mov al, byte ptr ds:[unk_c71ab4]
mov ecx, dword ptr ds:[unk_c71aa4]
mov edx, dword ptr ds:[unk_c71aa8]
mov byte ptr [esp + 4], al
mov al, byte ptr ds:[unk_c71ab7]
mov byte ptr [esp + 7], al
mov eax, dword ptr ds:[unk_c716a8]
mov dword ptr [esp + 8], ecx
mov cl, byte ptr ds:[unk_c71ab5]
mov dword ptr [esp + 010h], edx
mov dl, byte ptr ds:[unk_c71ab6]
mov ebx, offset unk_c716e0
cmp eax, ebx
mov byte ptr [esp + 5], cl
mov byte ptr [esp + 6], dl
jbe near ptr loc_719b26
push edi
loc_7198d2:
cmp byte ptr [ebx], 0
jne short loc_71993f
inc ebx
test bl, 3
je short loc_7198e6
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7198e0:
inc ebx
test bl, 3
jne short loc_7198e0
loc_7198e6:
cmp ebx, eax
jae near ptr loc_719b25
push ebx
mov ecx, offset unk_c71aa0
call near ptr CFont__struc_C71AA0__operator_assign
mov edx, dword ptr ds:[unk_c71aa8]
mov ecx, dword ptr ds:[unk_c71aa4]
mov al, byte ptr ds:[unk_c71ab4]
mov dword ptr [esp + 014h], edx
mov dl, byte ptr ds:[unk_c71ab6]
mov byte ptr [esp + 01Ah], dl
mov dl, byte ptr ds:[unk_c71ab7]
mov dword ptr [esp + 0Ch], ecx
mov cl, byte ptr ds:[unk_c71ab5]
mov byte ptr [esp + 8], al
mov al, byte ptr [esp + 01Ah]
mov byte ptr [esp + 9], cl
mov byte ptr [esp + 0Ah], al
mov byte ptr [esp + 0Bh], dl
add ebx, 030h
loc_71993f:
xor dl, dl
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], dl
cmp byte ptr [ebx], 07Eh
jne short loc_7199a9
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_719950:
test dl, dl
jne short loc_7199a9
xor ecx, ecx
mov cl, byte ptr ds:[unk_c71ac8]
push 0
lea edx, [esp + 0Ch]
push ecx
push edx
push ebx
call near ptr _ZN5CFont10ParseTokenEPcR5CRGBAhPc
mov ebx, eax
mov al, byte ptr ds:[unk_c71ac8]
add esp, 010h
test al, al
jne short loc_71999e
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esp + 9]
mov dl, byte ptr [esp + 0Ah]
mov byte ptr ds:[unk_c71ab4], al
mov al, byte ptr [esp + 0Bh]
mov byte ptr ds:[unk_c71ab5], cl
mov byte ptr ds:[unk_c71ab6], dl
mov byte ptr ds:[unk_c71ab7], al
loc_71999e:
cmp byte ptr [ebx], 07Eh
mov dl, byte ptr ds:[_ZN5CFont9PS2SymbolE]
je short loc_719950
loc_7199a9:
mov al, byte ptr [ebx]
xor ecx, ecx
mov cl, byte ptr ds:[unk_c71ac9]
sub al, 020h
test cl, cl
mov byte ptr [esp + 010h], al
je short loc_7199d3
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
call near ptr _ZN5CFont20FindSubFontCharacterEch
mov cl, al
add esp, 8
mov byte ptr [esp + 010h], cl
jmp short loc_7199e7
loc_7199d3:
cmp al, 091h
jne short loc_7199db
mov al, 040h
jmp short loc_7199e1
loc_7199db:
cmp al, 09Bh
jbe short loc_7199e1
xor al, al
loc_7199e1:
mov byte ptr [esp + 010h], al
mov cl, al
loc_7199e7:
fld dword ptr ds:[unk_c71abc]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_719a14
fld dword ptr ds:[unk_c71ac0]
fsub dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_c71abc]
fadd dword ptr ds:[unk_c71ac4]
fstp dword ptr [esp + 014h]
loc_719a14:
test dl, dl
je short loc_719a21
mov al, byte ptr ds:[unk_c71ac8]
test al, al
jne short loc_719a42
loc_719a21:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push ecx
call near ptr _ZN5CFont9PrintCharEffs
mov dl, byte ptr ds:[_ZN5CFont9PS2SymbolE]
mov cl, byte ptr [esp + 01Ch]
add esp, 0Ch
loc_719a42:
test dl, dl
je short loc_719a6b
movsx eax, byte ptr ds:[unk_c71ace]
fld dword ptr ds:[unk_c71ab0]
fmul dword ptr ds:[unk_85f100]
mov dword ptr [esp + 01Ch], eax
fiadd dword ptr [esp + 01Ch]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
jmp short loc_719adc
loc_719a6b:
cmp cl, 03Fh
mov al, cl
jne short loc_719a74
xor al, al
loc_719a74:
cmp byte ptr ds:[unk_c71aca], 1
jne short loc_719a9f
movsx edi, word ptr ds:[unk_c71acc]
imul edi, edi, 0D2h
movzx eax, al
movzx eax, byte ptr [edi + eax*1 + _ZN5CFont4SizeE]
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
jmp short loc_719abb
loc_719a9f:
movsx eax, word ptr ds:[unk_c71acc]
imul eax, eax, 0D2h
movzx eax, byte ptr [eax + unk_c71981]
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
loc_719abb:
movsx eax, byte ptr ds:[unk_c71ace]
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fadd st(0), st(1)
fmul dword ptr ds:[unk_c71aac]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fstp st(0)
loc_719adc:
test cl, cl
jne short loc_719aee
fld dword ptr ds:[unk_c71ab8]
fadd dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
loc_719aee:
cmp byte ptr [ebx], 0
je short loc_719afa
test dl, dl
jne short loc_719afe
inc ebx
jmp short loc_719b18
loc_719afa:
test dl, dl
je short loc_719b18
loc_719afe:
movsx ecx, word ptr ds:[unk_c71acc]
lea ecx, [ecx*4 + _ZN5CFont6SpriteE]
mov byte ptr ds:[_ZN5CFont9PS2SymbolE], 0
call near ptr _ZN9CSprite2d14SetRenderStateEv
loc_719b18:
mov eax, dword ptr ds:[unk_c716a8]
cmp ebx, eax
jb near ptr loc_7198d2
loc_719b25:
pop edi
loc_719b26:
call near ptr _ZN7CSprite17FlushSpriteBufferEv
call near ptr _ZN9CSprite2d18RenderVertexBufferEv
mov dword ptr ds:[unk_c716a8], offset unk_c716b0
pop ebx
loc_719b3b:
add esp, 018h
ret
db 090h
.text ends
end

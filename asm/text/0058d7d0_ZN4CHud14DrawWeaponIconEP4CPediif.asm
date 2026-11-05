.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CHud7SpritesE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN7CKeyGen17AppendStringToKeyEjPKc:near
extern _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern __ftol2:near
extern szString:byte
extern unk_858b8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_866c4c:byte
extern unk_866c50:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud14DrawWeaponIconEP4CPediif
public loc_58d829
public loc_58d831
public loc_58d917
public loc_58d98d
.text segment byte public use32 'CODE'
_ZN4CHud14DrawWeaponIconEP4CPediif:
mov eax, dword ptr ds:[_RwEngineInstance]
sub esp, 014h
push esi
push 2
push 9
call dword ptr [eax + 020h]
mov eax, dword ptr [esp + 024h]
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + eax*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 010h
test eax, eax
jle near ptr loc_58d917
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [eax + 0Ah]
mov edx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov esi, dword ptr [edx + 4]
cmp byte ptr [ecx + esi*1], 0
jns short loc_58d829
xor ecx, ecx
jmp short loc_58d831
loc_58d829:
mov edx, dword ptr [edx]
lea ecx, [ecx + ecx*2]
lea ecx, [edx + ecx*4]
loc_58d831:
mov esi, dword ptr [ecx]
test esi, esi
je near ptr loc_58d98d
mov eax, dword ptr [eax + 4]
push offset szString
push eax
call near ptr _ZN7CKeyGen17AppendStringToKeyEjPKc
push eax
push esi
call near ptr _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj
mov esi, eax
add esp, 010h
test esi, esi
je near ptr loc_58d98d
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [eax + 020h]
mov ecx, dword ptr [esi]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
fild dword ptr ds:[unk_c17048]
add esp, 010h
push 0
fmul dword ptr ds:[unk_859524]
push 0
push 0FFh
push 03F800000h
fmul dword ptr ds:[unk_866c50]
push 0FFh
push 0FFh
fmul dword ptr ds:[unk_858b8c]
push 0FFh
push 0FFh
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
fild dword ptr ds:[unk_c17044]
push eax
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c4c]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fild dword ptr [esp + 048h]
push ecx
push 03F800000h
fadd dword ptr [esp + 048h]
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 054h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp]
call near ptr _ZN7CSprite18RenderOneXLUSpriteEfffffhhhsfhhhff
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [edx + 020h]
add esp, 03Ch
pop esi
add esp, 014h
ret
loc_58d917:
fild dword ptr [esp + 020h]
fst dword ptr [esp + 8]
fild dword ptr [esp + 024h]
fst dword ptr [esp + 014h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c4c]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c50]
fadd st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 028h]
call near ptr __ftol2
lea ecx, [esp + 01Ch]
push eax
push 0FFh
push 0FFh
push 0FFh
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea eax, [esp + 0Ch]
push eax
mov ecx, offset _ZN4CHud7SpritesE
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
loc_58d98d:
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

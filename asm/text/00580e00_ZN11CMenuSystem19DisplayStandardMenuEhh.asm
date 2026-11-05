.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern TheText:byte
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14GetStringWidthEPthh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern __ftol2:near
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858b8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_8599d0:byte
extern unk_8665bc:byte
extern unk_bab230:byte
extern unk_bab231:byte
extern unk_bab232:byte
extern unk_bab238:byte
extern unk_bab239:byte
extern unk_bab23a:byte
extern unk_bab24c:byte
extern unk_bab24d:byte
extern unk_bab24e:byte
extern unk_bab25c:byte
extern unk_bab25d:byte
extern unk_bab25e:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN11CMenuSystem19DisplayStandardMenuEhh
public loc_580e38
public loc_580e80
public loc_580eb1
public loc_580ec6
public loc_580f76
public loc_580f78
public loc_580ff4
public loc_581021
public loc_581073
public loc_581094
public loc_58110a
public loc_581177
public loc_5811ec
public loc_5811f7
public loc_581216
public loc_581231
public loc_581250
public loc_5812c1
public loc_5812ff
public loc_581338
public loc_581360
public loc_58139b
public loc_5813d1
public loc_5813f4
public loc_5814d0
public loc_58152f
public loc_581550
public loc_581568
public loc_5815cc
public loc_58160a
public loc_581658
public loc_581663
public loc_581667
public loc_58168a
public loc_5816cb
.text segment byte public use32 'CODE'
_ZN11CMenuSystem19DisplayStandardMenuEhh:
sub esp, 01D8h
fild dword ptr ds:[unk_c17048]
mov byte ptr [esp + 014h], 0
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[g_blendDist_]
fmul st(0), st(1)
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
mov al, byte ptr [esp + 01E0h]
test al, al
jne short loc_580e38
mov byte ptr [esp + 014h], 078h
loc_580e38:
push ebx
push ebp
movzx ebp, byte ptr [esp + 01E4h]
push esi
mov esi, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov al, byte ptr [esi + 0414h]
test al, al
push edi
je near ptr loc_580f76
mov cl, byte ptr [esi + 03F7h]
xor eax, eax
test cl, cl
mov byte ptr [esp + 013h], 032h
jbe short loc_580ec6
movzx ecx, cl
lea ebx, [esi + 03A4h]
lea edi, [esi + 03FCh]
mov dword ptr [esp + 018h], ecx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_580e80:
movzx edx, ax
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
fadd dword ptr [edi]
call near ptr __ftol2
mov dword ptr [esp + 01Ch], eax
cmp byte ptr [ebx], 0
je short loc_580eb1
fld dword ptr ds:[unk_858a10]
mov byte ptr [esp + 013h], 046h
fmul st(0), st(1)
call near ptr __ftol2
mov dword ptr [esp + 028h], eax
loc_580eb1:
mov eax, dword ptr [esp + 018h]
add edi, 4
add ebx, 0Ah
dec eax
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 01Ch]
jne short loc_580e80
loc_580ec6:
movzx ecx, byte ptr [esi + 03F6h]
movzx edx, byte ptr [esp + 013h]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esi + 040Ch]
movzx eax, ax
fild dword ptr [esp + 018h]
fld st(1)
fmul dword ptr ds:[unk_8599d0]
mov dword ptr [esp + 018h], edx
push 0BEh
fmulp st(1), st(0)
push 0
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
push 0
fmul st(0), st(2)
push 0
faddp st(1), st(0)
fadd dword ptr [esi + 0410h]
fstp st(1)
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[g_blendDist_]
fiadd dword ptr [esp + 028h]
fadd dword ptr [esi + 040Ch]
fld dword ptr [esi + 0410h]
mov dword ptr [esp + 044h], ecx
fstp dword ptr [esp + 050h]
lea ecx, [esp + 024h]
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 048h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
push 1
push 0
push edx
push eax
add ecx, 03CCh
push ecx
lea edx, [esp + 048h]
push edx
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
jmp short loc_580f78
loc_580f76:
fstp st(0)
loc_580f78:
push 1
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17044]
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_8665bc]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont21SetDropShadowPositionEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 024h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 0
call near ptr _ZN5CFont14SetOrientationEh
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 03F7h]
xor cl, cl
add esp, 8
test dl, dl
mov byte ptr [esp + 013h], cl
jbe near ptr loc_581216
loc_580ff4:
movzx ebx, cl
lea edi, [ebx + ebx*4]
shl edi, 1
mov cl, byte ptr [edi + eax*1 + 03A4h]
test cl, cl
mov dword ptr [esp + 014h], edi
je near ptr loc_5811f7
mov cl, byte ptr [ebx + eax*1 + 03F2h]
test cl, cl
jge short loc_581021
mov cl, byte ptr [ebx + eax*1 + 03EEh]
loc_581021:
mov byte ptr [esp + 01Ch], cl
mov edx, dword ptr [esp + 01Ch]
push edx
call near ptr _ZN5CFont14SetOrientationEh
mov cl, byte ptr [esp + 028h]
xor eax, eax
mov al, 0E1h
sub al, cl
add esp, 4
push 0FFh
lea ecx, [esp + 034h]
push eax
push eax
push eax
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov al, byte ptr [esp + 017h]
add esp, 4
xor esi, esi
test al, al
jbe short loc_581094
mov edi, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
add edi, 03FCh
mov dword ptr [esp + 018h], ebx
loc_581073:
movzx ecx, si
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
fadd dword ptr [edi]
call near ptr __ftol2
add edi, 4
mov esi, eax
dec dword ptr [esp + 018h]
jne short loc_581073
mov edi, dword ptr [esp + 014h]
loc_581094:
movzx eax, byte ptr [esp + 01Ch]
sub eax, 0
je near ptr loc_581177
sub eax, 2
mov edx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
je short loc_58110a
lea eax, [edi + edx*1 + 03A4h]
push eax
mov ecx, offset TheText
mov ebx, edx
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
sub esp, 8
fmul dword ptr ds:[unk_859524]
movzx ecx, si
mov dword ptr [esp + 020h], ecx
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [ebx + 0410h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [ebx + 040Ch]
fiadd dword ptr [esp + 020h]
jmp near ptr loc_5811ec
loc_58110a:
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
lea ecx, [edi + eax*1 + 03A4h]
push ecx
mov ecx, offset TheText
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859524]
sub esp, 8
movzx edx, si
mov dword ptr [esp + 020h], edx
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [eax + 0410h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [eax + ebx*4 + 03FCh]
fadd dword ptr [eax + 040Ch]
fiadd dword ptr [esp + 020h]
jmp short loc_5811ec
loc_581177:
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov ecx, eax
lea edx, [edi + ecx*1 + 03A4h]
push edx
mov ecx, offset TheText
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859524]
sub esp, 8
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [eax + 0410h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + ebx*4 + 03FCh]
fmul dword ptr ds:[unk_858b8c]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
faddp st(1), st(0)
fadd dword ptr [eax + 040Ch]
movzx eax, si
mov dword ptr [esp + 020h], eax
fiadd dword ptr [esp + 020h]
loc_5811ec:
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_5811f7:
mov cl, byte ptr [esp + 013h]
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [eax + 03F7h]
inc cl
db 03Ah,0CAh ; cmp cl, dl
mov byte ptr [esp + 013h], cl
jb near ptr loc_580ff4
loc_581216:
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F6h]
xor bl, bl
test cl, cl
mov byte ptr [esp + 023h], bl
jbe near ptr loc_5816cb
loc_581231:
mov cl, byte ptr [eax + 03F7h]
xor dl, dl
test cl, cl
mov byte ptr [esp + 013h], dl
jbe near ptr loc_58168a
movzx ecx, bl
mov dword ptr [esp + 01Ch], ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_581250:
movzx esi, dl
lea edx, [esi + esi*2]
lea edi, [ecx + edx*4]
lea ebx, [edi + edi*4]
shl ebx, 1
mov dl, byte ptr [ebx + eax*1 + 041h]
test dl, dl
je near ptr loc_581667
mov dl, byte ptr [eax + 03F8h]
test dl, dl
je near ptr loc_581360
movsx edx, byte ptr [eax + 0415h]
cmp ecx, edx
jne short loc_5812c1
mov dl, byte ptr [ecx + eax*1 + 03D6h]
test dl, dl
je short loc_5812c1
mov al, byte ptr [esp + 024h]
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab23a]
sub cl, al
push 0FFh
xor edx, edx
mov dl, byte ptr ds:[unk_bab239]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab238]
sub cl, al
push edx
push ecx
lea ecx, [esp + 040h]
jmp near ptr loc_5813f4
loc_5812c1:
mov dl, byte ptr [ecx + eax*1 + 03E2h]
test dl, dl
push 0FFh
je short loc_5812ff
mov al, byte ptr [esp + 028h]
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab232]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab231]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab230]
sub cl, al
push edx
push ecx
lea ecx, [esp + 03Ch]
jmp near ptr loc_5813f4
loc_5812ff:
mov dl, byte ptr [ecx + eax*1 + 03D6h]
mov al, byte ptr [esp + 028h]
xor ecx, ecx
test dl, dl
je short loc_581338
mov cl, byte ptr ds:[unk_bab25e]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab25d]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab25c]
sub cl, al
push edx
push ecx
lea ecx, [esp + 064h]
jmp near ptr loc_5813f4
loc_581338:
mov cl, byte ptr ds:[unk_bab24e]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab24d]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab24c]
sub cl, al
push edx
push ecx
lea ecx, [esp + 060h]
jmp near ptr loc_5813f4
loc_581360:
mov dl, byte ptr [ecx + eax*1 + 03E2h]
test dl, dl
push 0FFh
je short loc_58139b
mov al, byte ptr [esp + 028h]
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab232]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab231]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab230]
sub cl, al
push edx
push ecx
lea ecx, [esp + 05Ch]
jmp short loc_5813f4
loc_58139b:
mov dl, byte ptr [ecx + eax*1 + 03D6h]
mov al, byte ptr [esp + 028h]
xor ecx, ecx
test dl, dl
je short loc_5813d1
mov cl, byte ptr ds:[unk_bab23a]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab239]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab238]
sub cl, al
push edx
push ecx
lea ecx, [esp + 054h]
jmp short loc_5813f4
loc_5813d1:
mov cl, byte ptr ds:[unk_bab25e]
sub cl, al
xor edx, edx
mov dl, byte ptr ds:[unk_bab25d]
sub dl, al
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[unk_bab25c]
sub cl, al
push edx
push ecx
lea ecx, [esp + 058h]
loc_5813f4:
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov dl, byte ptr [ebx + eax*1 + 041h]
lea ecx, [ebx + eax*1 + 041h]
add esp, 4
test dl, dl
je near ptr loc_581663
lea edx, [esp + 058h]
push edx
mov edx, dword ptr [eax + edi*4 + 02E4h]
mov eax, dword ptr [eax + edi*4 + 0224h]
push -1
push -1
push -1
push -1
push edx
push eax
push ecx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
mov ecx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
xor edx, edx
mov dl, byte ptr [esi + ecx*1 + 03EEh]
push edx
call near ptr _ZN5CFont14SetOrientationEh
lea eax, [esp + 07Ch]
push eax
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
fild dword ptr ds:[unk_c17048]
add esp, 020h
mov dword ptr [esp + 020h], 03F051EB8h
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_8665bc]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
lea ecx, [esp + 064h]
push 1
push ecx
call near ptr _ZN5CFont14GetStringWidthEPthh
mov edx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
fcomp dword ptr [edx + esi*4 + 03FCh]
add esp, 014h
fnstsw ax
test ah, 041h
jne short loc_58152f
jmp short loc_5814d0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5814d0:
fld dword ptr [esp + 018h]
sub esp, 8
fsub dword ptr ds:[g_blendDistInv_]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
lea eax, [esp + 064h]
push 1
push eax
call near ptr _ZN5CFont14GetStringWidthEPthh
mov ecx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
fcomp dword ptr [ecx + esi*4 + 03FCh]
add esp, 014h
fnstsw ax
test ah, 041h
je short loc_5814d0
loc_58152f:
mov cl, byte ptr [esp + 013h]
xor eax, eax
test cl, cl
jbe short loc_581568
mov edi, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
add edi, 03FCh
mov ebx, esi
jmp short loc_581550
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_581550:
movzx edx, ax
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fadd dword ptr [edi]
call near ptr __ftol2
add edi, 4
dec ebx
jne short loc_581550
loc_581568:
mov ecx, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
movzx edx, byte ptr [esi + ecx*1 + 03EEh]
sub edx, 0
movzx eax, ax
je near ptr loc_58160a
sub edx, 2
lea edx, [esp + 058h]
push edx
movzx edx, word ptr [esp + 02Ch]
je short loc_5815cc
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
sub esp, 8
mov dword ptr [esp + 020h], eax
fadd dword ptr [ecx + 0410h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [ecx + 040Ch]
fiadd dword ptr [esp + 020h]
jmp near ptr loc_581658
loc_5815cc:
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
sub esp, 8
mov dword ptr [esp + 020h], eax
fadd dword ptr [ecx + 0410h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [ecx + esi*4 + 03FCh]
fadd dword ptr [ecx + 040Ch]
fiadd dword ptr [esp + 020h]
jmp short loc_581658
loc_58160a:
lea edx, [esp + 058h]
push edx
movzx edx, word ptr [esp + 02Ch]
mov dword ptr [esp + 018h], edx
sub esp, 8
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fadd dword ptr [ecx + 0410h]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fld dword ptr [ecx + esi*4 + 03FCh]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fadd dword ptr [ecx + 040Ch]
fiadd dword ptr [esp + 020h]
loc_581658:
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_581663:
mov ecx, dword ptr [esp + 01Ch]
loc_581667:
mov dl, byte ptr [esp + 013h]
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
mov bl, byte ptr [eax + 03F7h]
inc dl
db 03Ah,0D3h ; cmp dl, bl
mov byte ptr [esp + 013h], dl
jb near ptr loc_581250
mov bl, byte ptr [esp + 023h]
loc_58168a:
fild dword ptr ds:[unk_c17048]
movzx ecx, word ptr [esp + 028h]
mov dword ptr [esp + 014h], ecx
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_8599d0]
fiadd dword ptr [esp + 014h]
call near ptr __ftol2
inc bl
mov byte ptr [esp + 023h], bl
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [ebp*4 + _ZN11CMenuSystem9MenuInUseE]
cmp bl, byte ptr [eax + 03F6h]
jb near ptr loc_581231
loc_5816cb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01D8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

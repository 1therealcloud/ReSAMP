.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10COcclusion17NumOccludersOnMapE:byte
extern _ZN10COcclusion25NumInteriorOccludersOnMapE:byte
extern __ftol2:near
extern _interiorOcclBoxes:byte
extern _occlBoxes:byte
extern fZero:byte
extern unk_858b90:byte
extern unk_8595ec:byte
extern unk_859e2c:byte
extern unk_85a778:byte
extern unk_8d5d68:byte
extern unk_c73cca:byte
extern unk_c73ccc:byte
extern unk_c73cce:byte
extern unk_c73cd0:byte
extern unk_c73cd2:byte
extern unk_c73cd4:byte
extern unk_c73cd5:byte
extern unk_c73cd6:byte
extern unk_c73fa2:byte
extern unk_c73fa4:byte
extern unk_c73fa6:byte
extern unk_c73fa8:byte
extern unk_c73faa:byte
extern unk_c73fac:byte
extern unk_c73fad:byte
extern unk_c73fae:byte
extern unk_c73fb0:byte
extern unk_c73fb1:byte
public _ZN10COcclusion6AddOneEfffffffffjb
public loc_71dd0f
public loc_71dd14
public loc_71dd19
public loc_71dd40
public loc_71dd53
public loc_71dd60
public loc_71dd73
public loc_71dd90
public loc_71dda3
public loc_71ddb0
public loc_71ddc3
public loc_71dde0
public loc_71ddf3
public loc_71de00
public loc_71de13
public loc_71df2a
public loc_71df31
public loc_71df5f
public loc_71e03d
.text segment byte public use32 'CODE'
_ZN10COcclusion6AddOneEfffffffffjb:
fld dword ptr [esp + 014h]
push ebx
push esi
fabs
push edi
xor edi, edi
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
mov esi, eax
fabs
mov dword ptr [esp + 020h], esi
call near ptr __ftol2
fld dword ptr [esp + 024h]
mov ebx, eax
fabs
mov dword ptr [esp + 01Ch], ebx
call near ptr __ftol2
test esi, esi
mov dword ptr [esp + 024h], eax
jne short loc_71dd0f
mov edi, 1
loc_71dd0f:
test ebx, ebx
jne short loc_71dd14
inc edi
loc_71dd14:
test eax, eax
jne short loc_71dd19
inc edi
loc_71dd19:
cmp edi, 1
jg near ptr loc_71e03d
fld dword ptr [esp + 028h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71dd53
jmp short loc_71dd40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_71dd40:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71dd40
loc_71dd53:
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
jne short loc_71dd73
loc_71dd60:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
je short loc_71dd60
loc_71dd73:
fld dword ptr [esp + 02Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71dda3
jmp short loc_71dd90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_71dd90:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71dd90
loc_71dda3:
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
jne short loc_71ddc3
loc_71ddb0:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
je short loc_71ddb0
loc_71ddc3:
fld dword ptr [esp + 030h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_71ddf3
jmp short loc_71dde0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_71dde0:
fadd dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_71dde0
loc_71ddf3:
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
jne short loc_71de13
loc_71de00:
fsub dword ptr ds:[unk_859e2c]
fcom dword ptr ds:[unk_859e2c]
fnstsw ax
test ah, 041h
je short loc_71de00
loc_71de13:
fmul dword ptr ds:[unk_8595ec]
mov al, byte ptr [esp + 038h]
test al, al
fstp dword ptr [esp + 030h]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esp + 028h]
jne near ptr loc_71df5f
mov edi, dword ptr ds:[_ZN10COcclusion17NumOccludersOnMapE]
cmp edi, 03E8h
jge near ptr loc_71e03d
fld dword ptr [esp + 010h]
lea esi, [edi + edi*8]
fmul dword ptr ds:[unk_858b90]
shl esi, 1
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + _occlBoxes], ax
call near ptr __ftol2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_c73fa2], ax
call near ptr __ftol2
fild dword ptr [esp + 020h]
mov word ptr [esi + unk_c73fa4], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fild dword ptr [esp + 01Ch]
mov word ptr [esi + unk_c73fa6], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fild dword ptr [esp + 024h]
mov word ptr [esi + unk_c73fa8], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_85a778]
mov word ptr [esi + unk_c73faa], ax
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_85a778]
mov byte ptr [esi + unk_c73fae], al
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_85a778]
mov byte ptr [esi + unk_c73fad], al
call near ptr __ftol2
mov byte ptr [esi + unk_c73fac], al
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_71df2a
or word ptr [esi + unk_c73fb0], 08000h
jmp short loc_71df31
loc_71df2a:
and byte ptr [esi + unk_c73fb1], 07Fh
loc_71df31:
xor eax, eax
mov ax, word ptr [esi + unk_c73fb0]
xor ax, word ptr ds:[unk_8d5d68]
mov word ptr ds:[unk_8d5d68], di
and eax, 07FFFh
xor word ptr [esi + unk_c73fb0], ax
inc edi
mov dword ptr ds:[_ZN10COcclusion17NumOccludersOnMapE], edi
pop edi
pop esi
pop ebx
ret
loc_71df5f:
mov edi, dword ptr ds:[_ZN10COcclusion25NumInteriorOccludersOnMapE]
cmp edi, 028h
jge near ptr loc_71e03d
fld dword ptr [esp + 010h]
lea esi, [edi + edi*8]
fmul dword ptr ds:[unk_858b90]
shl esi, 1
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + _interiorOcclBoxes], ax
call near ptr __ftol2
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b90]
mov word ptr [esi + unk_c73cca], ax
call near ptr __ftol2
fild dword ptr [esp + 020h]
mov word ptr [esi + unk_c73ccc], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fild dword ptr [esp + 01Ch]
mov word ptr [esi + unk_c73cce], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fild dword ptr [esp + 024h]
mov word ptr [esi + unk_c73cd0], ax
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_85a778]
mov word ptr [esi + unk_c73cd2], ax
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_85a778]
mov byte ptr [esi + unk_c73cd6], al
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_85a778]
mov byte ptr [esi + unk_c73cd5], al
call near ptr __ftol2
inc edi
mov byte ptr [esi + unk_c73cd4], al
mov dword ptr ds:[_ZN10COcclusion25NumInteriorOccludersOnMapE], edi
loc_71e03d:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

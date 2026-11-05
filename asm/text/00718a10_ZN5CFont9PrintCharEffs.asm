.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont9PS2SpriteE:byte
extern _ZN5CFont9PS2SymbolE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff:near
extern _ZN9CSprite2d4DrawERK5CRectRK5CRGBA:near
extern _getCharacterWidth:near
extern fZero:byte
extern unk_858620:byte
extern unk_858a10:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858cdc:byte
extern unk_858fc4:byte
extern unk_859048:byte
extern unk_85950c:byte
extern unk_859f00:byte
extern unk_85f100:byte
extern unk_863c00:byte
extern unk_864e10:byte
extern unk_8652c8:byte
extern unk_865348:byte
extern unk_8717b0:byte
extern unk_87291c:byte
extern unk_872920:byte
extern unk_872928:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c71aac:byte
extern unk_c71ab0:byte
extern unk_c71ab4:byte
extern unk_c71ab7:byte
extern unk_c71abc:byte
extern unk_c71ac9:byte
extern unk_c71acc:byte
public _ZN5CFont9PrintCharEffs
public loc_718aee
public loc_718b01
public loc_718b0c
public loc_718b33
public loc_718c37
public loc_718d12
public loc_718d8b
public loc_718e41
public loc_718e42
.text segment byte public use32 'CODE'
_ZN5CFont9PrintCharEffs:
fld dword ptr [esp + 8]
sub esp, 020h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_718e42
fild dword ptr ds:[unk_c17048]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jnp near ptr loc_718e42
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_718e42
fild dword ptr ds:[unk_c17044]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp near ptr loc_718e42
mov al, byte ptr ds:[_ZN5CFont9PS2SymbolE]
test al, al
je short loc_718aee
fld dword ptr ds:[unk_c71ab0]
mov eax, dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
xor ecx, ecx
mov cl, byte ptr ds:[unk_c71ab7]
mov dword ptr [esp + 010h], eax
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_c71ab0]
fmul dword ptr ds:[unk_85f100]
push ecx
push 0FFh
push 0FFh
fadd dword ptr [esp + 030h]
push 0FFh
lea ecx, [esp + 038h]
fstp dword ptr [esp + 028h]
fld dword ptr ds:[unk_c71ab0]
fmul dword ptr ds:[unk_865348]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 024h]
call near ptr _ZN5CRGBAC2Ehhhh
movzx ecx, byte ptr ds:[_ZN5CFont9PS2SymbolE]
push eax
lea edx, [esp + 014h]
push edx
lea ecx, [ecx*4 + _ZN5CFont9PS2SpriteE]
call near ptr _ZN9CSprite2d4DrawERK5CRectRK5CRGBA
add esp, 020h
ret
loc_718aee:
push ebx
mov bl, byte ptr [esp + 030h]
test bl, bl
mov byte ptr [esp + 7], 0
je short loc_718b01
cmp bl, 03Fh
jne short loc_718b0c
loc_718b01:
xor bl, bl
mov byte ptr [esp + 7], 1
mov byte ptr [esp + 030h], bl
loc_718b0c:
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _getCharacterWidth
fmul dword ptr ds:[unk_864e10]
mov al, byte ptr ds:[unk_c71ac9]
add esp, 4
cmp al, 1
fstp dword ptr [esp + 010h]
jne short loc_718b33
cmp bl, 0D0h
jne short loc_718b33
xor bl, bl
loc_718b33:
mov cl, bl
shr cl, 4
mov al, bl
movzx edx, cl
and al, 0Fh
movzx ecx, al
mov eax, dword ptr ds:[unk_c71acc]
test ax, ax
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858620]
fstp dword ptr [esp + 0Ch]
je near ptr loc_718c37
db 066h,03Dh,01h,00h ; cmp ax, 1
je near ptr loc_718c37
fmul dword ptr ds:[unk_858620]
mov al, byte ptr [esp + 7]
test al, al
fstp dword ptr [esp + 8]
jne near ptr loc_718e41
fld dword ptr ds:[unk_c71aac]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_85950c]
mov edx, dword ptr [esp + 028h]
sub esp, 8
mov dword ptr [esp + 028h], eax
fmul dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], edx
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_c71ab0]
fmul dword ptr ds:[unk_85950c]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858620]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858620]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 018h]
fsub dword ptr ds:[unk_858fc4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 018h]
fsub dword ptr ds:[unk_858fc4]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push edx
push ecx
push eax
lea eax, [esp + 034h]
push offset unk_c71ab4
push eax
call near ptr _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff
add esp, 028h
pop ebx
add esp, 020h
ret
loc_718c37:
fmul qword ptr ds:[unk_872928]
mov al, byte ptr [esp + 7]
test al, al
fstp dword ptr [esp + 8]
jne near ptr loc_718e41
fld dword ptr ds:[unk_c71abc]
mov ecx, dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 014h], ecx
fnstsw ax
test ah, 044h
jp near ptr loc_718d8b
cmp bl, 0C0h
fld dword ptr ds:[unk_c71aac]
fmul dword ptr ds:[unk_85950c]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 020h], edx
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_c71ab0]
jb short loc_718d12
fmul dword ptr ds:[unk_85950c]
push ecx
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_8652c8]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858620]
fsub dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_872920]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_859f00]
mov edx, dword ptr [esp + 0Ch]
fsubr st(0), st(1)
fstp dword ptr [esp]
push eax
push ecx
fsub dword ptr ds:[unk_863c00]
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp]
push ecx
push edx
push eax
push edx
push ecx
lea eax, [esp + 034h]
push offset unk_c71ab4
push eax
call near ptr _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff
add esp, 028h
pop ebx
add esp, 020h
ret
loc_718d12:
fmul dword ptr ds:[unk_858a10]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 8]
fadd dword ptr ds:[unk_8652c8]
fsub dword ptr ds:[unk_872920]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858620]
push eax
fsub dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
fld dword ptr [esp + 0Ch]
push ecx
fadd dword ptr ds:[unk_872920]
push eax
mov eax, dword ptr [esp + 018h]
push eax
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
push edx
push ecx
push edx
push eax
lea eax, [esp + 034h]
push offset unk_c71ab4
push eax
call near ptr _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff
add esp, 028h
pop ebx
add esp, 020h
ret
loc_718d8b:
fld dword ptr [esp + 02Ch]
push ecx
fadd dword ptr ds:[unk_859f00]
lea edx, [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_c71aac]
fmul dword ptr ds:[unk_85950c]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr ds:[unk_c71ab0]
fmul dword ptr ds:[unk_858a10]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 030h]
fadd dword ptr ds:[unk_859f00]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_8652c8]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858620]
fsub dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
fld dword ptr ds:[unk_872920]
fsubr st(0), st(1)
fadd dword ptr ds:[unk_858c58]
fstp dword ptr [esp]
push eax
push ecx
fsub dword ptr ds:[unk_859048]
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp]
push ecx
fld dword ptr [esp + 018h]
push ecx
fadd dword ptr ds:[unk_87291c]
fstp dword ptr [esp]
push eax
fld dword ptr [esp + 020h]
push ecx
fadd dword ptr ds:[unk_8717b0]
fstp dword ptr [esp]
push ecx
push offset unk_c71ab4
push edx
call near ptr _ZN9CSprite2d11AddToBufferERK5CRectRK5CRGBAffffffff
add esp, 028h
loc_718e41:
pop ebx
loc_718e42:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

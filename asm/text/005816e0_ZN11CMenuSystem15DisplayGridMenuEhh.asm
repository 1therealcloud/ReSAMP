.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _ZN11CMenuSystem9MenuInUseE:byte
extern _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:near
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern fOne:byte
extern unk_858b3c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN11CMenuSystem15DisplayGridMenuEhh
public loc_5816f5
public loc_581782
public loc_5817a4
public loc_5817c0
public loc_581875
public loc_58196b
public loc_581988
.text segment byte public use32 'CODE'
_ZN11CMenuSystem15DisplayGridMenuEhh:
sub esp, 044h
mov al, byte ptr [esp + 04Ch]
test al, al
db 0C6h,044h,024h,00h,00h ; mov byte ptr [esp], 0
jne short loc_5816f5
db 0C6h,044h,024h,00h,078h ; mov byte ptr [esp], 0x78
loc_5816f5:
push esi
movzx esi, byte ptr [esp + 04Ch]
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 0414h]
test cl, cl
je short loc_581782
movzx ecx, byte ptr [eax + 03F7h]
mov dword ptr [esp + 050h], ecx
push 0BEh
fild dword ptr [esp + 054h]
push 0
push 0
push 0
fmul dword ptr [eax + 03FCh]
lea ecx, [esp + 060h]
fst dword ptr [esp + 060h]
mov edx, dword ptr [eax + 040Ch]
fadd dword ptr [eax + 0410h]
fld dword ptr [esp + 060h]
fadd dword ptr [eax + 040Ch]
fld dword ptr [eax + 0410h]
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
mov ecx, dword ptr [esp + 4]
push 1
push 0
push eax
push ecx
push 0
lea edx, [esp + 03Ch]
push edx
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
loc_581782:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F7h]
xor dl, dl
test cl, cl
mov byte ptr [esp + 050h], 0
mov byte ptr [esp + 04Ch], dl
jbe near ptr loc_581988
push ebx
push edi
loc_5817a4:
xor bl, bl
test cl, cl
jbe near ptr loc_58196b
movzx ecx, dl
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5817c0:
movzx ecx, byte ptr [esp + 058h]
movzx edx, byte ptr [ecx + eax*1]
mov edi, dword ptr [edx*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
movsx edx, byte ptr [eax + 0415h]
cmp ecx, edx
mov dword ptr [esp + 028h], edi
jne near ptr loc_581875
fld dword ptr [esp + 0Ch]
movzx ecx, bl
fadd dword ptr ds:[fOne]
mov dword ptr [esp + 01Ch], ecx
push 0FFh
push 0E1h
fmul dword ptr [eax + 03FCh]
push 0E1h
push 0E1h
lea ecx, [esp + 030h]
fadd dword ptr [eax + 0410h]
fild dword ptr [esp + 02Ch]
fst dword ptr [esp + 020h]
fadd dword ptr ds:[fOne]
fmul dword ptr [eax + 03FCh]
fadd dword ptr [eax + 040Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 03FCh]
fadd dword ptr [eax + 0410h]
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 03FCh]
fadd dword ptr [eax + 040Ch]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 04Ch]
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 044h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea edx, [esp + 034h]
push edx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_581875:
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
movzx ecx, bl
mov dword ptr [esp + 018h], ecx
fmul dword ptr ds:[unk_859524]
mov edx, dword ptr [esp + 02Ah]
push 0FFh
fmul dword ptr ds:[unk_858b3c]
push edx
lea ecx, [esp + 02Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 03FCh]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 0410h]
fadd dword ptr [eax + 03FCh]
fsub dword ptr [esp + 01Ch]
fadd dword ptr [esp + 018h]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 020h]
fmul dword ptr [eax + 03FCh]
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 040Ch]
fadd dword ptr [eax + 03FCh]
fsub dword ptr [esp + 024h]
fadd dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 0410h]
fadd dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 040Ch]
mov eax, dword ptr [esp + 031h]
push eax
fadd dword ptr [esp + 028h]
push edi
fstp dword ptr [esp + 050h]
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 058h]
fstp dword ptr [esp + 054h]
call near ptr _ZN5CRGBAC2Ehhhh
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
mov al, byte ptr [esp + 060h]
add esp, 8
inc al
mov byte ptr [esp + 058h], al
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F7h]
inc bl
db 03Ah,0D9h ; cmp bl, cl
jb near ptr loc_5817c0
mov dl, byte ptr [esp + 054h]
loc_58196b:
mov eax, dword ptr [esi*4 + _ZN11CMenuSystem9MenuInUseE]
mov cl, byte ptr [eax + 03F7h]
inc dl
db 03Ah,0D1h ; cmp dl, cl
mov byte ptr [esp + 054h], dl
jb near ptr loc_5817a4
pop edi
pop ebx
loc_581988:
pop esi
add esp, 044h
ret
db 090h,090h,090h
.text ends
end

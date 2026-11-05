.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_4f5c60:near
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_85a310:byte
extern unk_862cf0:byte
extern unk_8cbc48:byte
extern unk_8cbc50:byte
extern unk_8cbc60:byte
extern unk_8cbc6c:byte
extern unk_8cbc70:byte
extern unk_8cbc80:byte
extern unk_8cbc94:byte
extern unk_8cbca4:byte
extern unk_8cbcac:byte
extern unk_8cbcb0:byte
extern unk_8cbcb8:byte
extern unk_8cbd3c:byte
extern unk_8cbd40:byte
extern unk_8cbd44:byte
extern unk_8cbd6c:byte
extern unk_8cbd70:byte
extern unk_8cc1c0:byte
extern unk_b6ba40:byte
extern unk_b6ba50:byte
extern unk_b6ba58:byte
extern unk_b6ba5c:byte
extern unk_b6ba68:byte
public sub_4f8070
public loc_4f8096
public loc_4f8098
public loc_4f80cb
public loc_4f80e1
public loc_4f80f3
public loc_4f80f9
public loc_4f8105
public loc_4f810b
public loc_4f812d
public loc_4f8131
public loc_4f815f
public loc_4f8175
public loc_4f818e
public loc_4f8192
public loc_4f819c
public loc_4f81b2
public loc_4f81e8
public loc_4f81ff
public loc_4f824a
public loc_4f8279
public loc_4f8281
public loc_4f82a2
public loc_4f82b8
public loc_4f82c7
public loc_4f82e1
public loc_4f82e5
public loc_4f82f7
public loc_4f833b
public loc_4f8344
.text segment byte public use32 'CODE'
sub_4f8070:
sub esp, 8
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [edx + 01Ch]
push esi
fcomp dword ptr ds:[unk_862cf0]
mov esi, ecx
mov dword ptr [esp + 4], 0
fnstsw ax
test ah, 5
jp short loc_4f8096
mov cl, 1
jmp short loc_4f8098
loc_4f8096:
xor cl, cl
loc_4f8098:
fld dword ptr [edx + 028h]
fcomp dword ptr ds:[fZero]
fld dword ptr [edx + 028h]
fnstsw ax
test ah, 041h
jne short loc_4f80e1
fcomp dword ptr ds:[unk_8cbd40]
fnstsw ax
test ah, 5
jp short loc_4f80cb
fld dword ptr [edx + 028h]
fdiv dword ptr ds:[unk_8cbd40]
fmul dword ptr ds:[unk_8cbd3c]
fchs
jmp short loc_4f8105
loc_4f80cb:
fld dword ptr ds:[unk_8cbd40]
fdiv dword ptr ds:[unk_8cbd40]
fmul dword ptr ds:[unk_8cbd3c]
fchs
jmp short loc_4f8105
loc_4f80e1:
fcomp dword ptr ds:[unk_8cbd44]
fnstsw ax
test ah, 041h
jne short loc_4f80f3
fld dword ptr [edx + 028h]
jmp short loc_4f80f9
loc_4f80f3:
fld dword ptr ds:[unk_8cbd44]
loc_4f80f9:
fdiv dword ptr ds:[unk_8cbd44]
fmul dword ptr ds:[unk_8cbd3c]
loc_4f8105:
test cl, cl
je short loc_4f810b
fchs
loc_4f810b:
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 010h]
fdivr dword ptr [edx + 024h]
fst dword ptr [esp + 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_4f812d
fld qword ptr ds:[unk_85a310]
jmp short loc_4f8131
loc_4f812d:
fld dword ptr [esp + 8]
loc_4f8131:
mov al, byte ptr [esi + 080h]
fxch st(1)
cmp al, 1
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
jne short loc_4f819c
mov ecx, dword ptr [edx + 010h]
fld dword ptr [ecx + 0648h]
fsin
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4f815f
fchs
loc_4f815f:
mov al, byte ptr [ecx + 0614h]
fmul dword ptr ds:[unk_8cbd6c]
test al, 020h
je short loc_4f8175
fadd dword ptr ds:[unk_8cbd70]
loc_4f8175:
fld dword ptr [esp + 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_4f818e
fld qword ptr ds:[unk_85a310]
jmp short loc_4f8192
loc_4f818e:
fld dword ptr [esp + 8]
loc_4f8192:
fxch st(1)
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fstp st(0)
loc_4f819c:
movsx eax, word ptr [esp + 014h]
dec eax
cmp eax, 4
db 0Fh,087h,036h,01h,00h,00h ; ja 0x4f82e1
db 0FFh,024h,085h,044h,083h,04Fh,00h ; jmp dword ptr [eax*4 + 0x4f8344]
loc_4f81b2:
fld dword ptr [edx + 040h]
fcomp dword ptr ds:[unk_858c80]
fld dword ptr [edx + 040h]
fnstsw ax
test ah, 041h
jne short loc_4f81e8
fsub dword ptr ds:[unk_858c80]
fmul dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_b6ba68]
fadd dword ptr ds:[unk_8cbcb0]
fadd dword ptr ds:[unk_8cbca4]
jmp near ptr loc_4f82c7
loc_4f81e8:
fmul dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8cbcac]
fadd dword ptr ds:[unk_8cbca4]
jmp near ptr loc_4f82c7
loc_4f81ff:
mov ecx, dword ptr [edx + 02Ch]
push ecx
mov ecx, esi
call near ptr sub_4f5c60
fmul dword ptr ds:[unk_b6ba40]
mov edx, dword ptr [edx + 010h]
cmp word ptr [edx + 022h], 01C9h
fadd dword ptr ds:[unk_8cbc70]
fld dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
fld dword ptr [esp + 4]
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
jne near ptr loc_4f82e5
fstp st(0)
fld dword ptr ds:[fOne]
jmp near ptr loc_4f82e5
loc_4f824a:
fld dword ptr [edx + 040h]
mov al, byte ptr [esi + 0B0h]
test al, al
fmul dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8cbcb8]
fld dword ptr ds:[unk_b6ba50]
fmul dword ptr [esi + 0ACh]
faddp st(1), st(0)
je short loc_4f8279
fadd dword ptr ds:[unk_b6ba58]
jmp short loc_4f82c7
loc_4f8279:
fadd dword ptr ds:[unk_8cbc80]
jmp short loc_4f82c7
loc_4f8281:
fld dword ptr [edx + 040h]
mov al, byte ptr [esi + 0B0h]
test al, al
fmul dword ptr ds:[unk_858cc4]
fmul dword ptr ds:[unk_8cbcb8]
je short loc_4f82a2
fadd dword ptr ds:[unk_8cbc6c]
jmp short loc_4f82c7
loc_4f82a2:
movzx eax, byte ptr [esi + 0AAh]
fadd dword ptr [eax*4 + unk_8cc1c0]
fadd dword ptr ds:[unk_8cbc60]
jmp short loc_4f82c7
loc_4f82b8:
fld dword ptr ds:[unk_b6ba5c]
fmul dword ptr [edx + 02Ch]
fadd dword ptr ds:[unk_8cbc94]
loc_4f82c7:
fld dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
fld dword ptr [esp + 4]
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
jmp short loc_4f82e5
loc_4f82e1:
fld dword ptr [esp + 014h]
loc_4f82e5:
mov ecx, dword ptr [esi + 4]
test byte ptr [ecx + 042Bh], 040h
je short loc_4f82f7
fmul dword ptr ds:[unk_8cbc48]
loc_4f82f7:
mov al, byte ptr [esi + 0244h]
test al, al
je short loc_4f833b
fld dword ptr [esi + 0248h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_4f833b
fld dword ptr [esi + 0248h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4f833b
fld dword ptr ds:[unk_8cbc50]
fmul dword ptr [esi + 0248h]
fadd dword ptr ds:[fOne]
fmulp st(1), st(0)
loc_4f833b:
pop esi
add esp, 8
ret 8
db 08Bh,0FFh
loc_4f8344:
dd offset loc_4f81b2
db 0FFh,081h,04Fh,00h,04Ah,082h,04Fh,00h,081h,082h,04Fh,00h,0B8h,082h,04Fh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

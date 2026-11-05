.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern fOne:byte
extern fZero:byte
extern unk_858a48:byte
extern unk_858cdc:byte
extern unk_865354:byte
public sub_5a42b0
public loc_5a42eb
public loc_5a4300
public loc_5a4329
public loc_5a433e
public loc_5a4375
.text segment byte public use32 'CODE'
sub_5a42b0:
sub esp, 8
mov ecx, dword ptr [eax + 070h]
push 017h
mov dword ptr [esp + 8], ecx
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
add esp, 4
fsub dword ptr ds:[unk_858a48]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5a42eb
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
loc_5a42eb:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5a4300
fstp st(0)
fld dword ptr ds:[fZero]
loc_5a4300:
fmul dword ptr ds:[unk_865354]
fstp dword ptr [esi]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [edi]
fld dword ptr [esi]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5a4329
mov dword ptr [esi], 03F800000h
loc_5a4329:
fld dword ptr [edi]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5a433e
mov dword ptr [edi], 03F800000h
loc_5a433e:
fld dword ptr [esi]
fadd dword ptr [edi]
fsubr dword ptr ds:[fOne]
fstp dword ptr [ebx]
fld dword ptr [esi]
fadd dword ptr [edi]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5a4375
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [esi]
fstp dword ptr [esi]
fmul dword ptr [edi]
fstp dword ptr [edi]
mov dword ptr [ebx], 0
add esp, 8
ret
loc_5a4375:
fstp st(0)
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end

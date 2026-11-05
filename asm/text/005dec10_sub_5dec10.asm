.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858c24:byte
extern unk_858c7c:byte
extern unk_858ee4:byte
extern unk_858ee8:byte
extern unk_858f08:byte
public sub_5dec10
public loc_5dec5c
public loc_5dec86
public loc_5dec9d
public loc_5decc1
public loc_5decdc
public loc_5dece2
.text segment byte public use32 'CODE'
sub_5dec10:
push ecx
fld dword ptr ds:[unk_858c24]
mov al, byte ptr [ecx + 0484h]
fcomp dword ptr [ecx + 0518h]
cmp al, 2
fnstsw ax
jne short loc_5dec9d
test ah, 5
jnp short loc_5dec5c
fld dword ptr [ecx + 0518h]
fld dword ptr ds:[unk_858ee4]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5dec5c
fld dword ptr ds:[unk_858ee4]
mov eax, dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fstp dword ptr [eax + 024h]
pop ecx
ret 4
loc_5dec5c:
fld dword ptr ds:[unk_858c24]
fcomp dword ptr [ecx + 0518h]
fnstsw ax
test ah, 5
jp short loc_5dec86
fld dword ptr ds:[unk_858c24]
mov eax, dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fstp dword ptr [eax + 024h]
pop ecx
ret 4
loc_5dec86:
fld dword ptr [ecx + 0518h]
mov eax, dword ptr [esp + 8]
fadd dword ptr ds:[fOne]
fstp dword ptr [eax + 024h]
pop ecx
ret 4
loc_5dec9d:
test ah, 5
jnp short loc_5decc1
fld dword ptr [ecx + 0518h]
fld dword ptr ds:[unk_858ee4]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5decc1
fld dword ptr ds:[unk_858ee4]
jmp short loc_5dece2
loc_5decc1:
fld dword ptr ds:[unk_858c24]
fcomp dword ptr [ecx + 0518h]
fnstsw ax
test ah, 5
jp short loc_5decdc
fld dword ptr ds:[unk_858c24]
jmp short loc_5dece2
loc_5decdc:
fld dword ptr [ecx + 0518h]
loc_5dece2:
fadd dword ptr ds:[unk_858f08]
movzx ecx, word ptr [ecx + 020h]
mov edx, dword ptr [esp + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858ee8]
fmul dword ptr ds:[unk_858c7c]
fsubp st(1), st(0)
fstp dword ptr [edx + 024h]
pop ecx
ret 4
db 090h,090h,090h
.text ends
end

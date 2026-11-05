.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CWindModifiers6NumberE:byte
extern _rand:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858a10:byte
extern unk_858b40:byte
extern unk_858b48:byte
extern unk_858cc4:byte
extern unk_858f10:byte
extern unk_859038:byte
extern unk_859978:byte
extern unk_c81460:byte
public sub_72c950
public loc_72c980
public loc_72c9a5
public loc_72ca22
public loc_72ca38
public loc_72ca65
public loc_72ca67
public loc_72cab5
.text segment byte public use32 'CODE'
sub_72c950:
sub esp, 018h
mov eax, dword ptr ds:[_ZN14CWindModifiers6NumberE]
xor dl, dl
test eax, eax
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
jle near ptr loc_72cab5
push esi
mov ecx, offset unk_c81460
mov esi, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_72c980:
mov eax, dword ptr [ecx + 4]
dec eax
jne near ptr loc_72ca67
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858b48]
fsub dword ptr [ecx]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_72c9a5
fchs
loc_72c9a5:
fcom dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 5
jp near ptr loc_72ca65
fmul dword ptr ds:[unk_859038]
fsubr dword ptr ds:[fOne]
fld dword ptr [esp + 020h]
fsub dword ptr [ecx - 8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fsub dword ptr [ecx - 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fsub dword ptr [ecx]
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 5
jp short loc_72ca65
fld dword ptr [esp + 4]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_72ca22
fld dword ptr ds:[fOne]
jmp short loc_72ca38
loc_72ca22:
fld dword ptr [esp + 4]
fsub dword ptr ds:[g_blendDist_]
fmul dword ptr ds:[unk_858f10]
fsubr dword ptr ds:[fOne]
loc_72ca38:
fmul dword ptr [ecx + 8]
mov dl, 1
fmulp st(1), st(0)
fmul dword ptr ds:[unk_858cc4]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fmul dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
loc_72ca65:
fstp st(0)
loc_72ca67:
add ecx, 014h
dec esi
jne near ptr loc_72c980
test dl, dl
pop esi
je short loc_72cab5
call near ptr _rand
and eax, 01Fh
sub eax, 010h
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov eax, dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859978]
fadd dword ptr ds:[fOne]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
mov eax, dword ptr [esp + 02Ch]
fmul dword ptr [esp + 8]
fadd dword ptr [eax]
fstp dword ptr [eax]
mov al, 1
add esp, 018h
ret
loc_72cab5:
xor al, al
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end

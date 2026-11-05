.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_617080:near
extern sub_6171f0:near
extern unk_86d2b8:byte
extern unk_8d26d0:byte
extern unk_8d2bd0:byte
public sub_617650
public loc_61767d
public loc_617698
public loc_6176bb
public loc_6176bd
public loc_6176d4
public loc_6176f3
public loc_617707
public loc_617747
public loc_617769
public loc_61777c
public loc_61777e
public loc_617795
.text segment byte public use32 'CODE'
sub_617650:
sub esp, 038h
push ebx
push esi
mov esi, ecx
lea eax, [esp + 0Ch]
push eax
lea ebx, [esi + 010h]
push ebx
call near ptr sub_617080
fld dword ptr [esp + 014h]
fcomp dword ptr [esi + 07Ch]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_61767d
mov ecx, dword ptr [esi + 07Ch]
mov dword ptr [esp + 0Ch], ecx
loc_61767d:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 088h]
fnstsw ax
test ah, 041h
jne short loc_617698
mov edx, dword ptr [esi + 088h]
mov dword ptr [esp + 0Ch], edx
loc_617698:
fld dword ptr [esi + 080h]
mov eax, dword ptr [esi + 08Ch]
fld dword ptr [esp + 010h]
mov dword ptr [esp + 8], eax
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6176bb
fstp dword ptr [esp + 010h]
jmp short loc_6176bd
loc_6176bb:
fstp st(0)
loc_6176bd:
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_6176d4
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
loc_6176d4:
mov eax, dword ptr [esi + 8]
fld dword ptr [esi + 084h]
cmp eax, 5
mov edx, dword ptr [esi + 090h]
mov dword ptr [esp + 8], edx
jne short loc_617769
xor ecx, ecx
mov eax, offset unk_8d26d0
loc_6176f3:
cmp word ptr [eax], 5
je short loc_617707
add eax, 028h
inc ecx
cmp eax, offset unk_8d2bd0
jl short loc_6176f3
or ecx, 0FFFFFFFFh
loc_617707:
fld dword ptr [esp + 0Ch]
lea esi, [ecx + ecx*4]
fabs
push edi
fmul dword ptr ds:[unk_86d2b8]
lea esi, [esi*8 + unk_8d26d0]
mov ecx, 0Ah
fsubr dword ptr ds:[fOne]
lea edi, [esp + 01Ch]
fld dword ptr ds:[fZero]
rep movsd
fcomp st(1)
fnstsw ax
test ah, 041h
pop edi
jne short loc_617747
fstp st(0)
fld dword ptr ds:[fZero]
loc_617747:
fxch st(1)
fsub dword ptr [esp + 024h]
fmul st(0), st(1)
fadd dword ptr [esp + 024h]
fxch st(1)
fld dword ptr [esp + 8]
fsub dword ptr [esp + 024h]
fmul st(0), st(1)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 8]
fstp st(0)
loc_617769:
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_61777c
fstp dword ptr [esp + 014h]
jmp short loc_61777e
loc_61777c:
fstp st(0)
loc_61777e:
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_617795
mov eax, dword ptr [esp + 8]
mov dword ptr [esp + 014h], eax
loc_617795:
push ebx
lea ecx, [esp + 010h]
push ecx
call near ptr sub_6171f0
add esp, 8
pop esi
pop ebx
add esp, 038h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end

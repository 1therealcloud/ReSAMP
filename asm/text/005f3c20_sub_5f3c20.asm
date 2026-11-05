.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern fZero:byte
extern sub_5f1600:near
extern sub_5f1fa0:near
extern unk_858f14:byte
public sub_5f3c20
public loc_5f3c35
public loc_5f3c38
public loc_5f3c5d
public loc_5f3c60
public loc_5f3cd8
public loc_5f3d19
public loc_5f3d5a
public loc_5f3d9b
.text segment byte public use32 'CODE'
sub_5f3c20:
sub esp, 06Ch
push esi
mov esi, dword ptr [esp + 074h]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
je short loc_5f3c35
add eax, 030h
jmp short loc_5f3c38
loc_5f3c35:
lea eax, [esi + 4]
loc_5f3c38:
mov edi, dword ptr [esp + 07Ch]
fld dword ptr [eax + 8]
lea ecx, [esp + 014h]
push ecx
push edi
push ecx
fstp dword ptr [esp]
call near ptr sub_5f1fa0
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_5f3c5d
add eax, 030h
jmp short loc_5f3c60
loc_5f3c5d:
lea eax, [esi + 4]
loc_5f3c60:
mov edx, dword ptr [eax + 8]
lea eax, [esp + 044h]
push eax
mov esi, edx
push edi
push esi
mov dword ptr [esp + 084h], edx
call near ptr sub_5f1fa0
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 054h]
push edx
push esi
call near ptr sub_5f1600
fld dword ptr ds:[fZero]
fld dword ptr [esp + 02Ch]
add esp, 018h
fsub dword ptr [esp + 8]
pop edi
fld dword ptr [esp + 014h]
pop esi
fsub dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5f3cd8
fstp st(0)
fld dword ptr [esp + 070h]
loc_5f3cd8:
fld dword ptr [esp + 018h]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5f3d19
fstp st(0)
fld dword ptr [esp + 070h]
loc_5f3d19:
fld dword ptr [esp + 024h]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5f3d5a
fstp st(0)
fld dword ptr [esp + 070h]
loc_5f3d5a:
fld dword ptr [esp + 030h]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fst dword ptr [esp + 070h]
fstp st(3)
fstp st(0)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5f3d9b
fstp st(0)
fld dword ptr [esp + 070h]
loc_5f3d9b:
fsqrt
push 0FFh
push 0
push 0
lea eax, [esp + 0Ch]
push eax
push ecx
mov ecx, dword ptr [esp + 08Ch]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esp]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
add esp, 06Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

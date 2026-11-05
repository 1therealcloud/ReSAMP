.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_683840
public loc_683869
public loc_68386c
public loc_683896
public loc_683899
public loc_6838cc
.text segment byte public use32 'CODE'
sub_683840:
sub esp, 0Ch
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov dword ptr [esp + 4], edx
je short loc_683869
add eax, 030h
jmp short loc_68386c
loc_683869:
lea eax, [ecx + 4]
loc_68386c:
fld dword ptr [esp + 4]
mov ecx, dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 8]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
test eax, eax
faddp st(1), st(0)
fchs
je short loc_683896
add eax, 030h
jmp short loc_683899
loc_683896:
lea eax, [ecx + 4]
loc_683899:
fld dword ptr [esp + 4]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 8]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd st(0), st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
fstp st(0)
test ah, 1
mov eax, 1
je short loc_6838cc
mov eax, 2
loc_6838cc:
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

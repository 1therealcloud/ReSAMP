.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_6d7bc0
public loc_6d7bd0
public loc_6d7be4
public loc_6d7c3c
public loc_6d7c4a
public loc_6d7c6e
public loc_6d7c78
public loc_6d7c7d
.text segment byte public use32 'CODE'
sub_6d7bc0:
mov eax, dword ptr [ecx + 014h]
sub esp, 0Ch
test eax, eax
lea edx, [eax + 030h]
jne short loc_6d7bd0
lea edx, [ecx + 4]
loc_6d7bd0:
test eax, eax
fld dword ptr [esp + 010h]
fsub dword ptr [edx]
lea edx, [eax + 030h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jne short loc_6d7be4
lea edx, [ecx + 4]
loc_6d7be4:
fld dword ptr [esp + 014h]
fsub dword ptr [edx + 4]
fst dword ptr [esp + 4]
fmul dword ptr [eax + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [eax + 4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
mov eax, dword ptr [ecx + 0590h]
fmul dword ptr ds:[fZero]
cmp eax, 9
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
jne short loc_6d7c4a
test ah, 041h
jne short loc_6d7c78
loc_6d7c3c:
mov eax, 0Dh
add eax, -0Dh
add esp, 0Ch
ret 8
loc_6d7c4a:
fld dword ptr [esp + 010h]
test ah, 041h
fcomp dword ptr ds:[fZero]
fnstsw ax
jne short loc_6d7c6e
test ah, 041h
jne short loc_6d7c3c
mov eax, 0Eh
add eax, -0Dh
add esp, 0Ch
ret 8
loc_6d7c6e:
test ah, 041h
mov eax, 010h
je short loc_6d7c7d
loc_6d7c78:
mov eax, 0Fh
loc_6d7c7d:
add eax, -0Dh
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

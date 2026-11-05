.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6458a0
public loc_6458af
public loc_6458b2
public loc_6458c3
public loc_6458c6
public loc_645907
.text segment byte public use32 'CODE'
sub_6458a0:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_6458af
add edx, 030h
jmp short loc_6458b2
loc_6458af:
lea edx, [eax + 4]
loc_6458b2:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6458c3
add eax, 030h
jmp short loc_6458c6
loc_6458c3:
lea eax, [esi + 4]
loc_6458c6:
fld dword ptr [edx]
pop esi
fsub dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [ecx + 020h]
fld st(1)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_645907
mov eax, 1
ret 4
loc_645907:
xor eax, eax
ret 4
db 090h,090h,090h,090h
.text ends
end

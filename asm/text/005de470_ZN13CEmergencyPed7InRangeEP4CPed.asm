.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858ca4:byte
public _ZN13CEmergencyPed7InRangeEP4CPed
public loc_5de48a
public loc_5de48d
public loc_5de499
public loc_5de49c
public loc_5de4d6
.text segment byte public use32 'CODE'
_ZN13CEmergencyPed7InRangeEP4CPed:
mov ecx, dword ptr [ecx + 058Ch]
test ecx, ecx
je short loc_5de4d6
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_5de48a
lea edx, [eax + 030h]
jmp short loc_5de48d
loc_5de48a:
add edx, 4
loc_5de48d:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5de499
add eax, 030h
jmp short loc_5de49c
loc_5de499:
lea eax, [ecx + 4]
loc_5de49c:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 041h
jne short loc_5de4d6
xor al, al
ret 4
loc_5de4d6:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h
.text ends
end

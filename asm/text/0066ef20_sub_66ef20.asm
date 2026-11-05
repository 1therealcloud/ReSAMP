.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f2f70:near
public sub_66ef20
public loc_66ef62
public loc_66ef78
.text segment byte public use32 'CODE'
sub_66ef20:
mov edx, dword ptr [esp + 8]
fld dword ptr [edx]
push esi
mov esi, dword ptr [esp + 010h]
fsub dword ptr [esi]
fld dword ptr [edx + 4]
fsub dword ptr [esi + 4]
fld dword ptr [edx + 8]
fsub dword ptr [esi + 8]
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
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_66ef62
xor al, al
pop esi
ret 010h
loc_66ef62:
mov eax, dword ptr [esp + 8]
test dword ptr [eax + 0478h], 08000h
je short loc_66ef78
mov al, 1
pop esi
ret 010h
loc_66ef78:
mov ecx, dword ptr [ecx + 024h]
push 4
push ecx
push esi
push edx
call near ptr sub_5f2f70
sub eax, 4
add esp, 010h
neg eax
sbb eax, eax
inc eax
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

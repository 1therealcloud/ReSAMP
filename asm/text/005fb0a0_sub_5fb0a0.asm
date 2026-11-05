.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c84c:byte
public sub_5fb0a0
public loc_5fb0c1
public loc_5fb0d4
public loc_5fb0e0
public loc_5fb0e3
public loc_5fb120
public loc_5fb126
public loc_5fb12f
.text segment byte public use32 'CODE'
sub_5fb0a0:
fld dword ptr ds:[unk_86c84c]
push edi
mov edi, dword ptr [ecx + 028h]
test edi, edi
je near ptr loc_5fb12f
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
lea esi, [ecx + 0Ch]
mov ebp, 7
loc_5fb0c1:
mov edx, dword ptr [esi]
test edx, edx
je short loc_5fb126
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5fb0d4
lea ecx, [edi + 4]
loc_5fb0d4:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_5fb0e0
add eax, 030h
jmp short loc_5fb0e3
loc_5fb0e0:
lea eax, [edx + 4]
loc_5fb0e3:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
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
fstp dword ptr [esp + 014h]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_5fb120
fstp st(0)
fld dword ptr [esp + 014h]
loc_5fb120:
test ebx, ebx
je short loc_5fb126
mov dword ptr [ebx], edx
loc_5fb126:
add esi, 4
dec ebp
jne short loc_5fb0c1
pop esi
pop ebp
pop ebx
loc_5fb12f:
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

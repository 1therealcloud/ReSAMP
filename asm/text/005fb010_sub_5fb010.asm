.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_5fb010
public loc_5fb030
public loc_5fb043
public loc_5fb04f
public loc_5fb052
public loc_5fb08f
public loc_5fb097
.text segment byte public use32 'CODE'
sub_5fb010:
push ecx
fld dword ptr ds:[fZero]
push edi
mov edi, dword ptr [ecx + 028h]
test edi, edi
je short loc_5fb097
push ebx
push esi
lea esi, [ecx + 0Ch]
mov ebx, 7
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5fb030:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5fb08f
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_5fb043
lea edx, [edi + 4]
loc_5fb043:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5fb04f
add eax, 030h
jmp short loc_5fb052
loc_5fb04f:
lea eax, [ecx + 4]
loc_5fb052:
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
fstp dword ptr [esp + 0Ch]
fcom dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
je short loc_5fb08f
fstp st(0)
fld dword ptr [esp + 0Ch]
loc_5fb08f:
add esi, 4
dec ebx
jne short loc_5fb030
pop esi
pop ebx
loc_5fb097:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

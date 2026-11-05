.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_977c10:byte
public _ZN10CPhoneInfo20FindNearestFreePhoneEP7CVector
public loc_4542f6
public loc_454329
public loc_45432b
public loc_454334
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo20FindNearestFreePhoneEP7CVector:
push ecx
push ebp
push esi
push edi
mov edi, dword ptr [ecx]
or ebp, 0FFFFFFFFh
xor esi, esi
test edi, edi
mov dword ptr [esp + 0Ch], 042700000h
jle short loc_454334
push ebx
mov ebx, offset unk_977c10
lea edx, [ecx + 0Ch]
sub ebx, ecx
mov ecx, dword ptr [esp + 018h]
loc_4542f6:
cmp dword ptr [ebx + edx*1], 0
jne short loc_45432b
fld dword ptr [edx - 4]
fsub dword ptr [ecx]
fld dword ptr [edx]
fsub dword ptr [ecx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_454329
fstp dword ptr [esp + 010h]
mov ebp, esi
jmp short loc_45432b
loc_454329:
fstp st(0)
loc_45432b:
inc esi
add edx, 034h
cmp esi, edi
jl short loc_4542f6
pop ebx
loc_454334:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ecx
ret 4
db 090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54ED20
public loc_54ed50
public loc_54ed8c
.text segment byte public use32 'CODE'
_sub_54ED20:
push ecx
mov edx, dword ptr [esp + 010h]
fld dword ptr [edx + 0Ch]
push esi
fcos
mov esi, dword ptr [esp + 010h]
test esi, esi
fstp dword ptr [esp + 4]
fld dword ptr [edx + 0Ch]
fsin
fstp dword ptr [esp + 014h]
je short loc_54ed8c
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 0Ch]
jmp short loc_54ed50
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54ed50:
fld dword ptr [esp + 4]
add ecx, 0Ch
fmul dword ptr [eax]
add eax, 0Ch
dec esi
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 8]
fsubp st(1), st(0)
fadd dword ptr [edx]
fstp dword ptr [ecx - 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [eax - 0Ch]
fld dword ptr [esp + 4]
fmul dword ptr [eax - 8]
faddp st(1), st(0)
fadd dword ptr [edx + 4]
fstp dword ptr [ecx - 8]
fld dword ptr [eax - 4]
fadd dword ptr [edx + 8]
fstp dword ptr [ecx - 4]
jne short loc_54ed50
loc_54ed8c:
pop esi
pop ecx
ret
db 090h
.text ends
end

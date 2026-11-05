.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
public _sub_5F3590
public loc_5f35c1
public loc_5f35e2
public loc_5f35e5
public loc_5f3621
public loc_5f3623
public loc_5f362e
.text segment byte public use32 'CODE'
_sub_5F3590:
sub esp, 8
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi + 8]
xor eax, eax
test edx, edx
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 4], 07F7FFFFFh
je short loc_5f362e
push ebx
mov ebx, dword ptr [edi + 4]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, edx
imul esi, esi, 07C4h
loc_5f35c1:
mov al, byte ptr [ebx + edx*1 - 1]
dec edx
sub esi, 07C4h
test al, al
js short loc_5f3623
mov ecx, dword ptr [edi]
add ecx, esi
je short loc_5f3623
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_5f35e2
add eax, 030h
jmp short loc_5f35e5
loc_5f35e2:
lea eax, [ecx + 4]
loc_5f35e5:
fld dword ptr [ebp]
fsub dword ptr [eax]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ebp + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_5f3621
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 014h], ecx
jmp short loc_5f3623
loc_5f3621:
fstp st(0)
loc_5f3623:
test edx, edx
jne short loc_5f35c1
mov eax, dword ptr [esp + 014h]
pop esi
pop ebp
pop ebx
loc_5f362e:
pop edi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

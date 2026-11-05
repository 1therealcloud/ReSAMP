.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d3698:byte
public sub_6e4510
public loc_6e4540
public loc_6e4561
public loc_6e4564
public loc_6e4590
public loc_6e4596
public loc_6e45a1
.text segment byte public use32 'CODE'
sub_6e4510:
sub esp, 02Ch
push ebx
mov ebx, dword ptr [esp + 034h]
push esi
mov esi, ebx
imul esi, esi, 02Ch
mov eax, ecx
mov eax, dword ptr [eax + 01A0Ch]
push edi
add esi, offset unk_8d3698
test eax, eax
mov ecx, 0Bh
lea edi, [esp + 0Ch]
rep movsd
je short loc_6e4596
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6e4540:
movzx ecx, byte ptr [eax + 0Ch]
cmp ecx, ebx
mov edx, dword ptr [eax + 4]
jne short loc_6e4590
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_6e4590
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6e4561
lea eax, [ecx + 030h]
jmp short loc_6e4564
loc_6e4561:
add eax, 4
loc_6e4564:
fld dword ptr [esp + 040h]
fsub dword ptr [eax]
fld dword ptr [esp + 044h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_6e45a1
loc_6e4590:
test edx, edx
mov eax, edx
jne short loc_6e4540
loc_6e4596:
pop edi
pop esi
mov al, 1
pop ebx
add esp, 02Ch
ret 010h
loc_6e45a1:
pop edi
pop esi
xor al, al
pop ebx
add esp, 02Ch
ret 010h
db 090h,090h,090h,090h
.text ends
end

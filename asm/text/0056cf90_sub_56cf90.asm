.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_56cf90
public loc_56cfb3
public loc_56cfe6
public loc_56cfee
public loc_56cffa
public loc_56cffd
public loc_56d036
public loc_56d038
.text segment byte public use32 'CODE'
sub_56cf90:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
xor ebx, ebx
mov dword ptr [esp + 010h], 07F7FFFFFh
mov esi, ecx
mov dword ptr [esp + 014h], 010h
loc_56cfb3:
mov ecx, esi
mov eax, dword ptr [ecx]
add esi, 8
test eax, eax
je short loc_56d038
mov dl, byte ptr [ecx + 4]
test dl, dl
jne short loc_56d038
mov dl, byte ptr [ecx + 5]
test dl, dl
jne short loc_56d038
mov edx, dword ptr [eax + 040h]
test dh, 1
jne short loc_56d038
mov dl, byte ptr [esp + 024h]
test dl, dl
je short loc_56cfe6
mov edx, dword ptr [eax + 046Ch]
test dh, dh
js short loc_56d038
loc_56cfe6:
test ebp, ebp
je short loc_56cfee
cmp ebp, ecx
je short loc_56d038
loc_56cfee:
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_56cffa
lea eax, [edx + 030h]
jmp short loc_56cffd
loc_56cffa:
add eax, 4
loc_56cffd:
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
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
jp short loc_56d036
fstp dword ptr [esp + 010h]
mov ebx, ecx
jmp short loc_56d038
loc_56d036:
fstp st(0)
loc_56d038:
dec dword ptr [esp + 014h]
jne near ptr loc_56cfb3
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
add esp, 8
ret 0Ch
db 090h,090h
.text ends
end

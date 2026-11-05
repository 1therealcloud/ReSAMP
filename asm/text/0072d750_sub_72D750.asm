.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72D750
public loc_72d75f
public loc_72d761
public loc_72d76f
public loc_72d771
public loc_72d797
public loc_72d799
public loc_72d7a7
public loc_72d7a9
public loc_72d7cc
public loc_72d7ce
public loc_72d7dc
public loc_72d7de
public loc_72d7ff
public loc_72d801
public loc_72d80f
public loc_72d811
.text segment byte public use32 'CODE'
_sub_72D750:
push ecx
mov ax, word ptr [ecx + 4]
test ax, ax
jge short loc_72d75f
movsx edx, ax
jmp short loc_72d761
loc_72d75f:
xor edx, edx
loc_72d761:
mov ax, word ptr [ecx + 8]
test ax, ax
jge short loc_72d76f
movsx eax, ax
jmp short loc_72d771
loc_72d76f:
xor eax, eax
loc_72d771:
push ebx
push esi
movsx esi, word ptr [ecx]
add esi, eax
add esi, edx
mov dword ptr [esp + 8], esi
push edi
mov edi, dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
fstp dword ptr [edi]
mov ax, word ptr [ecx + 4]
test ax, ax
jle short loc_72d797
movsx edx, ax
jmp short loc_72d799
loc_72d797:
xor edx, edx
loc_72d799:
mov ax, word ptr [ecx + 8]
test ax, ax
jle short loc_72d7a7
movsx eax, ax
jmp short loc_72d7a9
loc_72d7a7:
xor eax, eax
loc_72d7a9:
movsx esi, word ptr [ecx]
add esi, eax
add esi, edx
mov dword ptr [esp + 014h], esi
mov esi, dword ptr [esp + 018h]
fild dword ptr [esp + 014h]
fstp dword ptr [esi]
mov ax, word ptr [ecx + 6]
test ax, ax
jge short loc_72d7cc
movsx edx, ax
jmp short loc_72d7ce
loc_72d7cc:
xor edx, edx
loc_72d7ce:
mov ax, word ptr [ecx + 0Ah]
test ax, ax
jge short loc_72d7dc
movsx eax, ax
jmp short loc_72d7de
loc_72d7dc:
xor eax, eax
loc_72d7de:
movsx ebx, word ptr [ecx + 2]
add ebx, eax
add ebx, edx
mov dword ptr [esp + 014h], ebx
fild dword ptr [esp + 014h]
fstp dword ptr [edi + 4]
mov ax, word ptr [ecx + 6]
test ax, ax
jle short loc_72d7ff
movsx edx, ax
jmp short loc_72d801
loc_72d7ff:
xor edx, edx
loc_72d801:
mov ax, word ptr [ecx + 0Ah]
test ax, ax
jle short loc_72d80f
movsx eax, ax
jmp short loc_72d811
loc_72d80f:
xor eax, eax
loc_72d811:
movsx ebx, word ptr [ecx + 2]
add ebx, eax
add ebx, edx
mov dword ptr [esp + 014h], ebx
fild dword ptr [esp + 014h]
fstp dword ptr [esi + 4]
movsx eax, word ptr [ecx + 0Ch]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fstp dword ptr [edi + 8]
movsx ecx, word ptr [ecx + 0Eh]
mov dword ptr [esp + 014h], ecx
pop edi
fild dword ptr [esp + 010h]
fstp dword ptr [esi + 8]
pop esi
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

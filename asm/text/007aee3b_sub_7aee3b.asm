.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7aee3b
public loc_7aee4a
public loc_7aee5c
public loc_7aee63
public loc_7aee6f
public loc_7aee8b
public loc_7aee93
public loc_7aee99
public loc_7aeeb0
public loc_7aeeb8
public loc_7aeebb
public loc_7aeec1
public loc_7aeec3
public loc_7aeec6
.text segment byte public use32 'CODE'
sub_7aee3b:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
cmp dword ptr [ebp + 0Ch], eax
jne short loc_7aee4a
xor eax, eax
jmp short loc_7aeec6
loc_7aee4a:
mov eax, dword ptr [ecx + 010h]
push ebx
mov ebx, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 5], 1
push esi
push edi
je short loc_7aee63
loc_7aee5c:
mov eax, 080004005h
jmp short loc_7aeec3
loc_7aee63:
mov esi, dword ptr [ecx + 8]
xor edi, edi
test esi, esi
jbe short loc_7aee93
mov edx, dword ptr [ecx + 014h]
loc_7aee6f:
mov eax, dword ptr [edx]
cmp dword ptr [eax], ebx
jne short loc_7aee8b
cmp dword ptr [eax + 01Ch], 0
je short loc_7aee8b
mov eax, dword ptr [eax + 8]
cmp eax, dword ptr [ebp + 0Ch]
je short loc_7aee5c
cmp eax, dword ptr [ebp + 010h]
je short loc_7aee5c
mov ebx, dword ptr [ebp + 8]
loc_7aee8b:
inc edi
add edx, 4
cmp edi, esi
jb short loc_7aee6f
loc_7aee93:
xor edx, edx
test esi, esi
jbe short loc_7aeec1
loc_7aee99:
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax], ebx
jne short loc_7aeebb
mov esi, dword ptr [eax + 8]
cmp esi, dword ptr [ebp + 0Ch]
jne short loc_7aeeb0
mov esi, dword ptr [ebp + 010h]
jmp short loc_7aeeb8
loc_7aeeb0:
cmp esi, dword ptr [ebp + 010h]
jne short loc_7aeebb
mov esi, dword ptr [ebp + 0Ch]
loc_7aeeb8:
mov dword ptr [eax + 8], esi
loc_7aeebb:
inc edx
cmp edx, dword ptr [ecx + 8]
jb short loc_7aee99
loc_7aeec1:
xor eax, eax
loc_7aeec3:
pop edi
pop esi
pop ebx
loc_7aeec6:
pop ebp
ret 0Ch
.text ends
end

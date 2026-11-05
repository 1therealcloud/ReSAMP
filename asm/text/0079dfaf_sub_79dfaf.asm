.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79dfaf
public loc_79dfda
public loc_79dff3
public loc_79dff9
public loc_79e004
public loc_79e008
public loc_79e00a
public loc_79e01b
public loc_79e01e
.text segment byte public use32 'CODE'
sub_79dfaf:
push ebp
mov ebp, esp
sub esp, 014h
and dword ptr [ebp - 4], 0
push ebx
xor eax, eax
push esi
push edi
lea edi, [ebp - 014h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [eax + 0Ch]
xor ebx, ebx
xor edi, edi
inc ebx
test edx, edx
jbe short loc_79dff3
mov esi, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + 010h]
loc_79dfda:
mov ecx, dword ptr [eax]
mov ecx, dword ptr [esi + ecx*4]
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, 3
ja short loc_79e004
inc edi
add eax, 4
cmp edi, edx
mov dword ptr [ebp + ecx*4 - 014h], ebx
jb short loc_79dfda
loc_79dff3:
xor ecx, ecx
mov edx, ebx
xor eax, eax
loc_79dff9:
cmp dword ptr [ebp + eax*4 - 014h], 0
je short loc_79e008
xor edx, edx
jmp short loc_79e00a
loc_79e004:
xor eax, eax
jmp short loc_79e01e
loc_79e008:
mov ecx, ebx
loc_79e00a:
inc eax
cmp eax, 3
jb short loc_79dff9
test ecx, ecx
je short loc_79e01b
test edx, edx
jne short loc_79e01b
mov dword ptr [ebp - 4], ebx
loc_79e01b:
mov eax, dword ptr [ebp - 4]
loc_79e01e:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end

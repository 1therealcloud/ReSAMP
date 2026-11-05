.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a42e7
public loc_7a431b
public loc_7a4336
public loc_7a433a
public loc_7a433f
.text segment byte public use32 'CODE'
sub_7a42e7:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 050h]
movzx ecx, byte ptr [ecx + 051h]
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [edx], ecx
xor edx, edx
and eax, 0FFh
inc edx
cmp eax, edx
jne short loc_7a431b
cmp ecx, edx
jae short loc_7a433a
mov eax, dword ptr [ebp + 010h]
and dword ptr [eax], 0
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_7a4336
and dword ptr [eax], 0
jmp short loc_7a4336
loc_7a431b:
cmp eax, 2
jne short loc_7a433a
test ecx, ecx
jne short loc_7a433a
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 9
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_7a4336
mov dword ptr [eax], edx
loc_7a4336:
xor eax, eax
jmp short loc_7a433f
loc_7a433a:
mov eax, 080004005h
loc_7a433f:
pop ebp
ret 010h
.text ends
end

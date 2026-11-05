.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8dd010:byte
public sub_7a6f06
public loc_7a6f1b
public loc_7a6f24
public loc_7a6f32
public loc_7a6f4e
public loc_7a6f55
.text segment byte public use32 'CODE'
sub_7a6f06:
push ebp
mov ebp, esp
mov edx, dword ptr [ebp + 8]
sub edx, dword ptr [ebp + 0Ch]
and dword ptr [ebp + 8], 0
push ebx
push esi
mov ecx, offset unk_8dd010
push edi
loc_7a6f1b:
mov eax, dword ptr [ebp + 0Ch]
xor edi, edi
push 4
inc edi
pop esi
loc_7a6f24:
mov ebx, dword ptr [edx + eax*1]
cmp ebx, dword ptr [ecx]
je short loc_7a6f32
cmp dword ptr [eax], -1
je short loc_7a6f32
xor edi, edi
loc_7a6f32:
add ecx, 4
add eax, 4
dec esi
jne short loc_7a6f24
test edi, edi
jne short loc_7a6f55
add dword ptr [ebp + 8], 010h
cmp dword ptr [ebp + 8], 080h
jb short loc_7a6f1b
xor eax, eax
loc_7a6f4e:
pop edi
pop esi
pop ebx
pop ebp
ret 8
loc_7a6f55:
xor eax, eax
inc eax
jmp short loc_7a6f4e
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_7833be
public loc_7833e8
public loc_7833ed
public loc_783401
public loc_783403
public loc_783405
.text segment byte public use32 'CODE'
sub_7833be:
push ebx
mov ebx, dword ptr [esp + 8]
push ebx
mov edx, ecx
call near ptr sub_781efd
test eax, eax
je short loc_783405
push esi
lea esi, [edx + 010h]
mov eax, dword ptr [esi]
push edi
lea edi, [ebx + 010h]
cmp eax, dword ptr [edi]
jne short loc_783401
push ebp
push 4
pop ecx
xor ebp, ebp
repe cmpsd
pop ebp
jne short loc_7833ed
loc_7833e8:
xor eax, eax
inc eax
jmp short loc_783403
loc_7833ed:
cmp eax, 4
jne short loc_783401
push dword ptr [ebx + 018h]
push dword ptr [edx + 018h]
call near ptr sub_781f36
test eax, eax
jne short loc_7833e8
loc_783401:
xor eax, eax
loc_783403:
pop edi
pop esi
loc_783405:
pop ebx
ret 4
.text ends
end

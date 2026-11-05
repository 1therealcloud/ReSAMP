.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
public sub_782883
public loc_7828be
public loc_7828c0
.text segment byte public use32 'CODE'
sub_782883:
mov edx, dword ptr [esp + 4]
push edx
call near ptr sub_781efd
test eax, eax
je short loc_7828be
mov eax, dword ptr [ecx + 010h]
cmp eax, dword ptr [edx + 010h]
jne short loc_7828be
mov eax, dword ptr [ecx + 014h]
cmp eax, dword ptr [edx + 014h]
jne short loc_7828be
mov eax, dword ptr [ecx + 018h]
cmp eax, dword ptr [edx + 018h]
jne short loc_7828be
mov eax, dword ptr [ecx + 01Ch]
cmp eax, dword ptr [edx + 01Ch]
jne short loc_7828be
mov eax, dword ptr [ecx + 020h]
cmp eax, dword ptr [edx + 020h]
jne short loc_7828be
xor eax, eax
inc eax
jmp short loc_7828c0
loc_7828be:
xor eax, eax
loc_7828c0:
ret 4
.text ends
end

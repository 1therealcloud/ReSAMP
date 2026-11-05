.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a6cfb
public loc_7a6d0b
public loc_7a6d36
public loc_7a6d3c
public loc_7a6d3e
public loc_7a6d44
.text segment byte public use32 'CODE'
sub_7a6cfb:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor ebx, ebx
cmp dword ptr [edi + 4], ebx
mov esi, ecx
jbe short loc_7a6d3c
loc_7a6d0b:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 060h]
cmp ecx, dword ptr [eax]
jne short loc_7a6d36
mov eax, dword ptr [eax + 034h]
cmp eax, dword ptr [esp + 014h]
jae short loc_7a6d36
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
call near ptr sub_785538
test eax, eax
je short loc_7a6d44
loc_7a6d36:
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_7a6d0b
loc_7a6d3c:
xor eax, eax
loc_7a6d3e:
pop edi
pop esi
pop ebx
ret 8
loc_7a6d44:
xor eax, eax
inc eax
jmp short loc_7a6d3e
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a4343
public loc_7a4353
public loc_7a437e
public loc_7a4384
public loc_7a4386
public loc_7a438c
.text segment byte public use32 'CODE'
sub_7a4343:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor ebx, ebx
cmp dword ptr [edi + 4], ebx
mov esi, ecx
jbe short loc_7a4384
loc_7a4353:
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 060h]
cmp ecx, dword ptr [eax]
jne short loc_7a437e
mov eax, dword ptr [eax + 034h]
cmp eax, dword ptr [esp + 014h]
jae short loc_7a437e
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
call near ptr sub_785538
test eax, eax
je short loc_7a438c
loc_7a437e:
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_7a4353
loc_7a4384:
xor eax, eax
loc_7a4386:
pop edi
pop esi
pop ebx
ret 8
loc_7a438c:
xor eax, eax
inc eax
jmp short loc_7a4386
.text ends
end

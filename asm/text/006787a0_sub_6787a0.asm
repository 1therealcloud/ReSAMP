.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6787a0
public loc_6787c5
.text segment byte public use32 'CODE'
sub_6787a0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 014h], eax
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CFh
jne short loc_6787c5
mov eax, dword ptr [esi + 8]
mov esi, dword ptr [esi + 014h]
mov dword ptr [eax + 01Ch], esi
mov dword ptr [eax + 018h], esi
loc_6787c5:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

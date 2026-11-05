.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_730ad0
public loc_730af4
.text segment byte public use32 'CODE'
sub_730ad0:
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [ecx + 014h]
cmp eax, edx
jge short loc_730af4
mov edx, dword ptr [ecx + 018h]
push esi
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + eax*4], esi
inc dword ptr [ecx + 014h]
mov al, 1
pop esi
ret 4
loc_730af4:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

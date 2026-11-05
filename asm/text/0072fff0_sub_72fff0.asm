.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_72fff0
public loc_730015
.text segment byte public use32 'CODE'
sub_72fff0:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [ecx + 0Ch]
push esi
mov esi, dword ptr [ecx + 010h]
inc esi
cmp eax, edx
mov dword ptr [ecx + 010h], esi
jge short loc_730015
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [edx + eax*4], esi
inc dword ptr [ecx + 014h]
mov al, 1
pop esi
ret 4
loc_730015:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end

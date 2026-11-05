.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0992c:byte
extern unk_c09948:byte
public sub_5f7f10
public loc_5f7f23
public loc_5f7f39
public loc_5f7f3c
.text segment byte public use32 'CODE'
sub_5f7f10:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0480h]
test eax, eax
jne short loc_5f7f3c
mov eax, offset unk_c0992c
loc_5f7f23:
cmp dword ptr [eax], ecx
je short loc_5f7f39
add eax, 4
cmp eax, offset unk_c09948
jl short loc_5f7f23
cmp dword ptr ds:[unk_c09948], ecx
jne short loc_5f7f3c
loc_5f7f39:
mov al, 1
ret
loc_5f7f3c:
xor al, al
ret
db 090h
.text ends
end

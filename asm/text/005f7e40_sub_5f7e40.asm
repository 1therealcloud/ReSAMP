.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c098e0:byte
extern unk_c09948:byte
extern unk_c0afe8:byte
public sub_5f7e40
public loc_5f7e50
public loc_5f7e62
public loc_5f7e73
.text segment byte public use32 'CODE'
sub_5f7e40:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset unk_c09948
push ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f7e50:
mov bl, byte ptr [ecx + unk_c098e0]
test bl, bl
je short loc_5f7e62
test edx, edx
je short loc_5f7e62
cmp dword ptr [eax], edx
je short loc_5f7e73
loc_5f7e62:
add eax, 02D4h
inc ecx
cmp eax, offset unk_c0afe8
jl short loc_5f7e50
xor al, al
pop ebx
ret
loc_5f7e73:
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

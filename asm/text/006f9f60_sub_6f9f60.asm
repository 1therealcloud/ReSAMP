.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c3ab00:byte
public sub_6f9f60
public loc_6f9f70
public loc_6f9f7f
.text segment byte public use32 'CODE'
sub_6f9f60:
mov edx, dword ptr [esp + 4]
push esi
or esi, 0FFFFFFFFh
xor eax, eax
mov ecx, offset unk_c3ab00
nop
loc_6f9f70:
cmp edx, ecx
je short loc_6f9f7f
inc eax
add ecx, 040h
cmp eax, 040h
jl short loc_6f9f70
mov eax, esi
loc_6f9f7f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

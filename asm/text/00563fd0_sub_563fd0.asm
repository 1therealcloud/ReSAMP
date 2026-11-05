.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7ce48:byte
extern unk_b7d168:byte
public sub_563fd0
public loc_563fe0
public loc_563ff6
.text segment byte public use32 'CODE'
sub_563fd0:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset unk_b7ce48
jmp short loc_563fe0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_563fe0:
cmp dword ptr [ecx], edx
je short loc_563ff6
add ecx, 0190h
inc eax
cmp ecx, offset unk_b7d168
jl short loc_563fe0
or eax, 0FFFFFFFFh
loc_563ff6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

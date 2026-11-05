.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c92148:byte
extern unk_c92168:byte
public sub_855fd0
public loc_855fd7
.text segment byte public use32 'CODE'
sub_855fd0:
mov eax, offset unk_c92148
xor ecx, ecx
loc_855fd7:
mov dword ptr [eax - 4], ecx
mov byte ptr [eax], cl
mov byte ptr [eax + 1], cl
mov byte ptr [eax + 2], cl
add eax, 010h
cmp eax, offset unk_c92168
jl short loc_855fd7
ret
db 090h,090h,090h
.text ends
end

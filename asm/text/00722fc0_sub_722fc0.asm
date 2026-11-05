.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c7f15c:byte
extern unk_c7f85c:byte
public sub_722fc0
public loc_722fd1
public loc_722feb
.text segment byte public use32 'CODE'
sub_722fc0:
mov dx, word ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov eax, offset unk_c7f15c
xor ecx, ecx
loc_722fd1:
cmp byte ptr [eax - 2], cl
je short loc_722feb
cmp dword ptr [eax], esi
jne short loc_722feb
cmp word ptr [eax - 4], dx
jne short loc_722feb
mov byte ptr [eax - 2], cl
mov word ptr [eax - 4], 0101h
mov dword ptr [eax], ecx
loc_722feb:
add eax, 038h
cmp eax, offset unk_c7f85c
jl short loc_722fd1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

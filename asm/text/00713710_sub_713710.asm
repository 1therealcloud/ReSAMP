.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6c158:byte
public _sub_713710
public loc_713712
public loc_713727
.text segment byte public use32 'CODE'
_sub_713710:
xor eax, eax
loc_713712:
mov cl, byte ptr [eax + unk_c6c158]
test cl, cl
je short loc_713727
inc eax
cmp eax, 015Eh
jl short loc_713712
or eax, 0FFFFFFFFh
loc_713727:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z16MakeSaveNameSavePc
public loc_5d0e75
public loc_5d0e84
public loc_5d0e8c
.text segment byte public use32 'CODE'
_Z16MakeSaveNameSavePc:
cmp byte ptr [eax], 0
je short loc_5d0e8c
loc_5d0e75:
mov cl, byte ptr [eax]
cmp cl, 0Ah
je short loc_5d0e8c
cmp cl, 03Fh
jne short loc_5d0e84
mov byte ptr [eax], 020h
loc_5d0e84:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_5d0e75
loc_5d0e8c:
ret
db 090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_5A4140:near
extern unk_bc1290:byte
public _sub_856690
.text segment byte public use32 'CODE'
_sub_856690:
mov ecx, offset unk_bc1290
jmp near ptr _sub_5A4140
db 090h,090h,090h,090h,090h,090h
.text ends
end

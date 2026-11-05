.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14psSelectDevicev:near
public _Z14RsSelectDevicev
.text segment byte public use32 'CODE'
_Z14RsSelectDevicev:
jmp near ptr _Z14psSelectDevicev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

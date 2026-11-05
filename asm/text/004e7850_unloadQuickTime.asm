.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_819770:near
extern sub_819840:near
public _unloadQuickTime
.text segment byte public use32 'CODE'
_unloadQuickTime:
call near ptr sub_819840
jmp near ptr sub_819770
db 090h,090h,090h,090h,090h,090h
.text ends
end

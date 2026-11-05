.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr8ReadLineEiPci:near
public _Z8ReadLineiPci
.text segment byte public use32 'CODE'
_Z8ReadLineiPci:
jmp near ptr _ZN8CFileMgr8ReadLineEiPci
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

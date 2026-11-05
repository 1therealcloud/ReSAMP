.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public _ZN10CMemoryMgr4FreeEPv
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr4FreeEPv:
jmp near ptr _free
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

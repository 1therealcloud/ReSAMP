.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
public j_j__free
.text segment byte public use32 'CODE'
j_j__free:
jmp near ptr _ZN10CMemoryMgr4FreeEPv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

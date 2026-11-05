.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
public _Z8OpenFilePKcS0_
.text segment byte public use32 'CODE'
_Z8OpenFilePKcS0_:
jmp near ptr _ZN8CFileMgr8OpenFileEPKcS1_
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

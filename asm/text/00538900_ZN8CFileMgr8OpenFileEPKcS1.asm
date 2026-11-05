.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fopen:near
public _ZN8CFileMgr8OpenFileEPKcS1_
.text segment byte public use32 'CODE'
_ZN8CFileMgr8OpenFileEPKcS1_:
jmp near ptr _fopen
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

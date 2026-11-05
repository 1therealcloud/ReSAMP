.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr9CloseFileEi:near
public _Z9CloseFilei
.text segment byte public use32 'CODE'
_Z9CloseFilei:
jmp near ptr _ZN8CFileMgr9CloseFileEi
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

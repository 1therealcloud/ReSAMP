.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fclose:near
public _ZN8CFileMgr9CloseFileEi
.text segment byte public use32 'CODE'
_ZN8CFileMgr9CloseFileEi:
jmp near ptr _fclose
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

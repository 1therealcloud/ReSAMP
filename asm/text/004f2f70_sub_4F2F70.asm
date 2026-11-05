.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr10ms_dirNameE:byte
public _sub_4F2F70
.text segment byte public use32 'CODE'
_sub_4F2F70:
mov eax, offset _ZN8CFileMgr10ms_dirNameE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

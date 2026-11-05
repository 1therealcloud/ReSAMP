.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr10ms_runningE:byte
public _sub_421140
.text segment byte public use32 'CODE'
_sub_421140:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

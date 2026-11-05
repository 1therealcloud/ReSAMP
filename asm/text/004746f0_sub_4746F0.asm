.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
public _sub_4746F0
.text segment byte public use32 'CODE'
_sub_4746F0:
mov eax, offset _ZN12CCutsceneMgr17ms_cutsceneOffsetE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

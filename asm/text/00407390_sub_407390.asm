.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
public _sub_407390
.text segment byte public use32 'CODE'
_sub_407390:
mov al, byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

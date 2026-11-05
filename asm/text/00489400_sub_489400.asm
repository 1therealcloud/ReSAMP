.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
public _sub_489400
.text segment byte public use32 'CODE'
_sub_489400:
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

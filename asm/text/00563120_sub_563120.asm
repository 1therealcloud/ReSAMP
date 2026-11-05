.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
public _sub_563120
.text segment byte public use32 'CODE'
_sub_563120:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
ret
db 090h,090h,090h,090h
.text ends
end

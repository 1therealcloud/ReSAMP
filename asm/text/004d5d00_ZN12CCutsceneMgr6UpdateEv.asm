.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr14Update_overlayEv:near
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
public _ZN12CCutsceneMgr6UpdateEv
public loc_4d5d0e
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr6UpdateEv:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE]
test eax, eax
je short loc_4d5d0e
jmp near ptr _ZN12CCutsceneMgr14Update_overlayEv
loc_4d5d0e:
ret
db 090h
.text ends
end

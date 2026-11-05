.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryD2Ev:near
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZdlPv:near
public _ZN12CCutsceneMgr8ShutdownEv
public loc_4d5e7b
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr8ShutdownEv:
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
test ecx, ecx
push esi
mov esi, ecx
je short loc_4d5e7b
call near ptr _ZN10CDirectoryD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4d5e7b:
pop esi
ret
db 090h,090h,090h
.text ends
end

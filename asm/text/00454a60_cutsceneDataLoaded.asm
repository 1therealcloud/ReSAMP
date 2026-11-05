.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
public _cutsceneDataLoaded
.text segment byte public use32 'CODE'
_cutsceneDataLoaded:
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE]
xor eax, eax
cmp ecx, 2
sete al
ret
db 090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryC2Ei:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneProcessingE:byte
extern _ZN12CCutsceneMgr21ms_wasCutsceneSkippedE:byte
extern _Znwj:near
extern _eh_handler_4d5a20:near
extern unk_b5f850:byte
extern unk_b5f853:byte
extern unk_b5f855:byte
public _ZN12CCutsceneMgr10InitialiseEv
public loc_4d5a9a
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr10InitialiseEv:
push -1
push offset _eh_handler_4d5a20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
xor ebx, ebx
push 010h
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], ebx
mov byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], bl
mov byte ptr ds:[unk_b5f850], bl
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneProcessingE], bl
mov byte ptr ds:[unk_b5f853], bl
mov byte ptr ds:[_ZN12CCutsceneMgr21ms_wasCutsceneSkippedE], bl
mov byte ptr ds:[unk_b5f855], bl
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 4], eax
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
je short loc_4d5a9a
push 0200h
mov ecx, eax
call near ptr _ZN10CDirectoryC2Ei
mov dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE], eax
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4d5a9a:
mov ecx, dword ptr [esp + 8]
mov dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE], ebx
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end

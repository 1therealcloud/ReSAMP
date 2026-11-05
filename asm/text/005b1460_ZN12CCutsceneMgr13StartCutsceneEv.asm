.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _?CSDatFileLoaded:byte
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
extern _ZN12CCutsceneMgr21ms_cutscenePlayStatusE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN7CCamera15SetWideScreenOnEv:near
extern _ZN7CCamera20SetCamCutSceneOffSetERK7CVector:near
extern _ZN7CCamera21TakeControlWithSplineEs:near
extern _ZN9CPlantMgr28PreUpdateOnceForNewCameraPosERK7CVector:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN12CCutsceneMgr13StartCutsceneEv
public loc_5b14bc
public loc_5b14c8
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr13StartCutsceneEv:
mov al, byte ptr ds:[_?CSDatFileLoaded]
test al, al
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutscenePlayStatusE], 1
je short loc_5b14c8
push offset _ZN12CCutsceneMgr17ms_cutsceneOffsetE
mov ecx, offset TheCamera
call near ptr _ZN7CCamera20SetCamCutSceneOffSetERK7CVector
push 2
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21TakeControlWithSplineEs
mov ecx, offset TheCamera
call near ptr _ZN7CCamera15SetWideScreenOnEv
push 0
push 0
push 1
push 0
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
mov eax, dword ptr ds:[unk_b6f03c]
add esp, 010h
test eax, eax
je short loc_5b14bc
add eax, 030h
push eax
call near ptr _ZN9CPlantMgr28PreUpdateOnceForNewCameraPosERK7CVector
pop ecx
ret
loc_5b14bc:
mov eax, offset unk_b6f02c
push eax
call near ptr _ZN9CPlantMgr28PreUpdateOnceForNewCameraPosERK7CVector
pop ecx
loc_5b14c8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

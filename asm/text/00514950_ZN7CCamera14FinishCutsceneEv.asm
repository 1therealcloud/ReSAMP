.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera23SetPercentAlongCutSceneEf:near
public _ZN7CCamera14FinishCutsceneEv
.text segment byte public use32 'CODE'
_ZN7CCamera14FinishCutsceneEv:
push esi
push 042C80000h
mov esi, ecx
call near ptr _ZN7CCamera23SetPercentAlongCutSceneEf
mov dword ptr [esi + 0140h], 03F800000h
mov byte ptr [esi + 01Dh], 1
pop esi
ret
db 090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic15TimeOfLastEventE:byte
extern _ZN10CGameLogic9GameStateE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
extern unk_b7ce74:byte
public _ZN10CGameLogic17ForceDeathRestartEv
.text segment byte public use32 'CODE'
_ZN10CGameLogic17ForceDeathRestartEv:
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
imul ecx, ecx, 0190h
push 0
mov al, 1
push 0
mov byte ptr [ecx + unk_b7ce74], al
add edx, 0FFFFF447h
push 0
mov ecx, offset TheCamera
mov byte ptr ds:[_ZN10CGameLogic9GameStateE], al
mov dword ptr ds:[_ZN10CGameLogic15TimeOfLastEventE], edx
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 0
push 040800000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
ret
db 090h,090h
.text ends
end

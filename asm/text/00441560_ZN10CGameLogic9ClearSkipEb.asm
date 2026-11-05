.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
public _ZN10CGameLogic9ClearSkipEb
public loc_441572
public loc_441598
public loc_4415b3
.text segment byte public use32 'CODE'
_ZN10CGameLogic9ClearSkipEb:
mov al, byte ptr [esp + 4]
test al, al
mov eax, dword ptr ds:[_ZN10CGameLogic9SkipStateE]
je short loc_441572
cmp eax, 4
je short loc_4415b3
loc_441572:
cmp eax, 2
jne short loc_441598
push 0
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 1
push 03F000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
loc_441598:
push 0
mov dword ptr ds:[_ZN10CGameLogic9SkipStateE], 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
and byte ptr [eax + 010Fh], 0FEh
loc_4415b3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

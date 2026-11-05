.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZTV15CTaskSimpleChat:byte
extern aChat:byte
public _ZN15CTaskSimpleChatC2Ei
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleChatC2Ei:
mov eax, dword ptr [esp + 4]
push esi
push 0
push offset aChat
push 01A0h
push eax
push 0C0800000h
push 040800000h
push 0Ch
push 0
mov esi, ecx
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset _ZTV15CTaskSimpleChat
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

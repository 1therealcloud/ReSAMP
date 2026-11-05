.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleHandsUp@@6B@:byte
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern aHandsup:byte
public ??0CTaskSimpleHandsUp@@QAE@H@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleHandsUp@@QAE@H@Z:
mov eax, dword ptr [esp + 4]
push esi
push 0
push offset aHandsup
push 019Dh
push eax
push 0C0800000h
push 040800000h
push 08Eh
push 0
mov esi, ecx
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset ??_7CTaskSimpleHandsUp@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleLookAbout@@6B@:byte
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern aLookabout:byte
public ??0CTaskSimpleLookAbout@@QAE@H@Z
.text segment byte public use32 'CODE'
??0CTaskSimpleLookAbout@@QAE@H@Z:
mov eax, dword ptr [esp + 4]
push esi
push 0
push offset aLookabout
push 01A6h
push eax
push 0C0800000h
push 040800000h
push 9
push 0
mov esi, ecx
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset ??_7CTaskSimpleLookAbout@@6B@
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

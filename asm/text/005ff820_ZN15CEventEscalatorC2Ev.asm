.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CEventC2Ev:near
extern _ZTV15CEventEscalator:byte
public _ZN15CEventEscalatorC2Ev
.text segment byte public use32 'CODE'
_ZN15CEventEscalatorC2Ev:
push esi
mov esi, ecx
call near ptr _ZN6CEventC2Ev
mov dword ptr [esi], offset _ZTV15CEventEscalator
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

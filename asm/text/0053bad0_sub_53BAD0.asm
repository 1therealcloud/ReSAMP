.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
public _sub_53BAD0
.text segment byte public use32 'CODE'
_sub_53BAD0:
push esi
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
mov esi, eax
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
mov ecx, eax
mov eax, esi
xor edx, edx
div ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13BreakObject_cC2Ev:near
extern __vector_constructor:near
extern nullsub_95:near
public _ZN14BreakManager_cC2Ev
.text segment byte public use32 'CODE'
_ZN14BreakManager_cC2Ev:
push esi
push offset nullsub_95
push offset _ZN13BreakObject_cC2Ev
push 040h
mov esi, ecx
push 020h
push esi
call near ptr __vector_constructor
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end

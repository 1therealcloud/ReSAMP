.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_5820e0:byte
public _eh_unwind_5820e0_0
public _eh_handler_5820e0
.text segment byte public use32 'CODE'
_eh_unwind_5820e0_0:
push offset _ZN5CRGBAD2Ev
push 040h
push 4
lea eax, [ebp - 010Ch]
push eax
call near ptr __vector_destructor
ret
_eh_handler_5820e0:
mov eax, offset _eh_funcinfo_5820e0
jmp near ptr ___CxxFrameHandler
.text ends
end

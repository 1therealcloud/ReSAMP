.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_552520:byte
extern dummy_43E1A0:near
public _eh_unwind_552520_0
public _eh_handler_552520
.text segment byte public use32 'CODE'
_eh_unwind_552520_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 010h
jmp near ptr dummy_43E1A0
_eh_handler_552520:
mov eax, offset _eh_funcinfo_552520
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

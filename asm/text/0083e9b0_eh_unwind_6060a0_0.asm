.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__dtor:near
extern CEventScriptedAttractor__dtor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_6060a0:byte
public _eh_unwind_6060a0_0
public _eh_unwind_6060a0_1
public _eh_handler_6060a0
.text segment byte public use32 'CODE'
_eh_unwind_6060a0_0:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventScriptedAttractor__dtor
_eh_unwind_6060a0_1:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventAttractor__dtor
_eh_handler_6060a0:
mov eax, offset _eh_funcinfo_6060a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

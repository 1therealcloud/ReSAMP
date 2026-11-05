.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_440d10:byte
extern dummy_43E1A0:near
public _eh_unwind_440d10_0
public _eh_unwind_440d10_1
public _eh_handler_440d10
.text segment byte public use32 'CODE'
_eh_unwind_440d10_0:
lea ecx, [ebp - 030h]
jmp near ptr dummy_43E1A0
_eh_unwind_440d10_1:
lea ecx, [ebp - 02Ch]
jmp near ptr dummy_43E1A0
_eh_handler_440d10:
mov eax, offset _eh_funcinfo_440d10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

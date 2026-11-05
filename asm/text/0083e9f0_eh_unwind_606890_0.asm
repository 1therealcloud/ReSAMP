.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CObjectScanner__dtor:near
extern _CEvent_85AF18__destructor:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_606890:byte
public _eh_unwind_606890_0
public _eh_unwind_606890_1
public _eh_handler_606890
.text segment byte public use32 'CODE'
_eh_unwind_606890_0:
lea ecx, [ebp - 05Ch]
jmp near ptr CObjectScanner__dtor
_eh_unwind_606890_1:
lea ecx, [ebp - 084h]
jmp near ptr _CEvent_85AF18__destructor
_eh_handler_606890:
mov eax, offset _eh_funcinfo_606890
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh
.text ends
end

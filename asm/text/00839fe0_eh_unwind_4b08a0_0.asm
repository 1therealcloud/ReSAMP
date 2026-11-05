.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGunAimedAtD2Ev:near
extern _ZN22CEventEditableResponseD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_4b08a0:byte
public _eh_unwind_4b08a0_0
public _eh_unwind_4b08a0_1
public _eh_unwind_4b08a0_2
public _eh_unwind_4b08a0_3
public _eh_handler_4b08a0
.text segment byte public use32 'CODE'
_eh_unwind_4b08a0_0:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN16CEventGunAimedAtD2Ev
_eh_unwind_4b08a0_1:
lea ecx, [ebp - 03Ch]
jmp near ptr _ZN22CEventEditableResponseD2Ev
_eh_unwind_4b08a0_2:
lea ecx, [ebp - 024h]
jmp near ptr _ZN16CEventGunAimedAtD2Ev
_eh_unwind_4b08a0_3:
lea ecx, [ebp - 024h]
jmp near ptr _ZN22CEventEditableResponseD2Ev
_eh_handler_4b08a0:
mov eax, offset _eh_funcinfo_4b08a0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CTaskSimpleGangDriveByD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_519810:byte
public _eh_unwind_519810_0
public _eh_handler_519810
.text segment byte public use32 'CODE'
_eh_unwind_519810_0:
lea ecx, [ebp - 050h]
jmp near ptr _ZN22CTaskSimpleGangDriveByD2Ev
_eh_handler_519810:
mov eax, offset _eh_funcinfo_519810
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

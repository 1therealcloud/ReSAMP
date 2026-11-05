.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysicalD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_59f660:byte
public _eh_unwind_59f660_0
public _eh_handler_59f660
.text segment byte public use32 'CODE'
_eh_unwind_59f660_0:
mov ecx, dword ptr [ebp - 01Ch]
jmp near ptr _ZN9CPhysicalD2Ev
_eh_handler_59f660:
mov eax, offset _eh_funcinfo_59f660
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_51b850:byte
extern unk_b70098:byte
public _eh_unwind_51b850_0
public _eh_handler_51b850
.text segment byte public use32 'CODE'
_eh_unwind_51b850_0:
mov eax, dword ptr ds:[unk_b70098]
and eax, 0FFFFFFFEh
mov dword ptr ds:[unk_b70098], eax
ret
_eh_handler_51b850:
mov eax, offset _eh_funcinfo_51b850
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

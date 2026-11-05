.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_68aa70:byte
extern unk_c19684:byte
public _eh_unwind_68aa70_0
public _eh_handler_68aa70
.text segment byte public use32 'CODE'
_eh_unwind_68aa70_0:
mov eax, dword ptr ds:[unk_c19684]
and eax, 0FFFFFFFEh
mov dword ptr ds:[unk_c19684], eax
ret
_eh_handler_68aa70:
mov eax, offset _eh_funcinfo_68aa70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

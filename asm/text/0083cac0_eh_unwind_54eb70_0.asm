.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMatrixLinkD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_54eb70:byte
public _eh_unwind_54eb70_0
public _eh_unwind_54eb70_1
public _eh_unwind_54eb70_2
public _eh_unwind_54eb70_3
public _eh_unwind_54eb70_4
public _eh_handler_54eb70
.text segment byte public use32 'CODE'
_eh_unwind_54eb70_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN11CMatrixLinkD2Ev
_eh_unwind_54eb70_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 054h
jmp near ptr _ZN11CMatrixLinkD2Ev
_eh_unwind_54eb70_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0A8h
jmp near ptr _ZN11CMatrixLinkD2Ev
_eh_unwind_54eb70_3:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0FCh
jmp near ptr _ZN11CMatrixLinkD2Ev
_eh_unwind_54eb70_4:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0150h
jmp near ptr _ZN11CMatrixLinkD2Ev
_eh_handler_54eb70:
mov eax, offset _eh_funcinfo_54eb70
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

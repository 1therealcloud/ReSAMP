.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Interior_stuff_dtor:near
extern _ZN10Interior_cD2Ev:near
extern _ZN6List_cD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_598580:byte
public _eh_unwind_598580_0
public _eh_unwind_598580_1
public _eh_unwind_598580_2
public _eh_unwind_598580_3
public _eh_handler_598580
.text segment byte public use32 'CODE'
_eh_unwind_598580_0:
push offset _ZN10Interior_cD2Ev
push 8
push 0794h
mov eax, dword ptr [ebp - 010h]
push eax
call near ptr __vector_destructor
ret
_eh_unwind_598580_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 03CA0h
jmp near ptr _ZN6List_cD2Ev
_eh_unwind_598580_2:
push offset Interior_stuff_dtor
push 8
push 0BCh
mov eax, dword ptr [ebp - 010h]
add eax, 03CACh
push eax
call near ptr __vector_destructor
ret
_eh_unwind_598580_3:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0428Ch
jmp near ptr _ZN6List_cD2Ev
_eh_handler_598580:
mov eax, offset _eh_funcinfo_598580
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

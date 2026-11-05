.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera_obj2__destructor:near
extern CamPath_ctor_dtor:near
extern _ZN10CPlaceableD2Ev:near
extern _ZN4CCamD2Ev:near
extern _ZN7CMatrixD2Ev:near
extern ___CxxFrameHandler:near
extern __vector_destructor:near
extern _eh_funcinfo_51a450:byte
public _eh_unwind_51a450_0
public _eh_unwind_51a450_1
public _eh_unwind_51a450_2
public _eh_unwind_51a450_3
public _eh_unwind_51a450_4
public _eh_unwind_51a450_5
public _eh_unwind_51a450_6
public _eh_unwind_51a450_7
public _eh_unwind_51a450_8
public _eh_unwind_51a450_9
public _eh_handler_51a450
.text segment byte public use32 'CODE'
_eh_unwind_51a450_0:
mov ecx, dword ptr [ebp - 010h]
jmp near ptr _ZN10CPlaceableD2Ev
_eh_unwind_51a450_1:
push offset _ZN4CCamD2Ev
push 3
push 0238h
mov eax, dword ptr [ebp - 010h]
add eax, 0174h
push eax
call near ptr __vector_destructor
ret
_eh_unwind_51a450_2:
push offset CamPath_ctor_dtor
push 4
push 4
mov eax, dword ptr [ebp - 010h]
add eax, 0960h
push eax
call near ptr __vector_destructor
ret
_eh_unwind_51a450_3:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0974h
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_4:
mov ecx, dword ptr [ebp - 010h]
add ecx, 09BCh
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_5:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0A04h
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_6:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0A4Ch
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_7:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0A94h
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_8:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0ADCh
jmp near ptr _ZN7CMatrixD2Ev
_eh_unwind_51a450_9:
push offset CCamera_obj2__destructor
push 5
push 010h
mov eax, dword ptr [ebp - 010h]
add eax, 0CF4h
push eax
call near ptr __vector_destructor
ret
_eh_handler_51a450:
mov eax, offset _eh_funcinfo_51a450
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

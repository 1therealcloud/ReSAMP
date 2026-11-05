.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__dtor:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN5CTaskdlEPv:near
extern _ZN6CEventdlEPv:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_63e990:byte
public _eh_unwind_63e990_0
public _eh_unwind_63e990_1
public _eh_unwind_63e990_2
public _eh_unwind_63e990_3
public _eh_unwind_63e990_4
public _eh_unwind_63e990_5
public _eh_unwind_63e990_6
public _eh_unwind_63e990_7
public _eh_unwind_63e990_8
public _eh_unwind_63e990_9
public _eh_unwind_63e990_11
public _eh_unwind_63e990_10
public _eh_handler_63e990
.text segment byte public use32 'CODE'
_eh_unwind_63e990_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63e990_1:
lea ecx, [ebp - 060h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_63e990_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63e990_3:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventDraggedOutCar__dtor
_eh_unwind_63e990_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63e990_5:
lea ecx, [ebp - 060h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_63e990_6:
lea ecx, [ebp - 04Ch]
jmp near ptr CEventDraggedOutCar__dtor
_eh_unwind_63e990_7:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63e990_8:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63e990_9:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventDraggedOutCar__dtor
_eh_unwind_63e990_11:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63e990_10:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_handler_63e990:
mov eax, offset _eh_funcinfo_63e990
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end

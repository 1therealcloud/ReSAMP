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
extern _eh_funcinfo_63f970:byte
public _eh_unwind_63f970_6
public _eh_unwind_63f970_7
public _eh_unwind_63f970_8
public _eh_unwind_63f970_9
public _eh_unwind_63f970_10
public _eh_unwind_63f970_11
public _eh_unwind_63f970_0
public _eh_unwind_63f970_1
public _eh_unwind_63f970_2
public _eh_unwind_63f970_3
public _eh_unwind_63f970_4
public _eh_unwind_63f970_5
public _eh_handler_63f970
.text segment byte public use32 'CODE'
_eh_unwind_63f970_6:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63f970_7:
lea ecx, [ebp - 054h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_63f970_8:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63f970_9:
lea ecx, [ebp - 02Ch]
jmp near ptr CEventDraggedOutCar__dtor
_eh_unwind_63f970_10:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63f970_11:
lea ecx, [ebp - 040h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_63f970_0:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63f970_1:
lea ecx, [ebp - 054h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_unwind_63f970_2:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63f970_3:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN5CTaskdlEPv
pop ecx
ret
_eh_unwind_63f970_4:
mov eax, dword ptr [ebp + 4]
push eax
call near ptr _ZN6CEventdlEPv
pop ecx
ret
_eh_unwind_63f970_5:
lea ecx, [ebp - 054h]
jmp near ptr _ZN16CEventGroupEventD2Ev
_eh_handler_63f970:
mov eax, offset _eh_funcinfo_63f970
jmp near ptr ___CxxFrameHandler
db 0CCh
.text ends
end

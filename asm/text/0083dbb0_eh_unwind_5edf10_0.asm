.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5edf10:byte
extern sub_5ec340:near
public _eh_unwind_5edf10_0
public _eh_unwind_5edf10_1
public _eh_unwind_5edf10_2
public _eh_unwind_5edf10_3
public _eh_unwind_5edf10_4
public _eh_unwind_5edf10_5
public _eh_unwind_5edf10_6
public _eh_unwind_5edf10_7
public _eh_unwind_5edf10_8
public _eh_handler_5edf10
.text segment byte public use32 'CODE'
_eh_unwind_5edf10_0:
mov ecx, dword ptr [ebp - 0ACh]
jmp near ptr sub_5ec340
_eh_unwind_5edf10_1:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 010h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_2:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 020h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_3:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 030h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_4:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 040h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_5:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 050h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_6:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 060h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_7:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 070h
jmp near ptr sub_5ec340
_eh_unwind_5edf10_8:
mov ecx, dword ptr [ebp - 0ACh]
add ecx, 080h
jmp near ptr sub_5ec340
_eh_handler_5edf10:
mov eax, offset _eh_funcinfo_5edf10
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ec410:byte
extern sub_5ec1f0:near
extern sub_5ec260:near
public _eh_unwind_5ec410_0
public _eh_unwind_5ec410_1
public _eh_unwind_5ec410_2
public _eh_handler_5ec410
.text segment byte public use32 'CODE'
_eh_unwind_5ec410_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0Ch
jmp near ptr sub_5ec1f0
_eh_unwind_5ec410_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 01Ch
jmp near ptr sub_5ec1f0
_eh_unwind_5ec410_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 02Ch
jmp near ptr sub_5ec260
_eh_handler_5ec410:
mov eax, offset _eh_funcinfo_5ec410
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

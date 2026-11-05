.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntityD2Ev:near
extern _ZN22CAEFrontendAudioEntityD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_507670:byte
extern sub_506c30:near
public _eh_unwind_507670_0
public _eh_unwind_507670_1
public _eh_unwind_507670_2
public _eh_handler_507670
.text segment byte public use32 'CODE'
_eh_unwind_507670_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0B4h
jmp near ptr _ZN22CAEFrontendAudioEntityD2Ev
_eh_unwind_507670_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntityD2Ev
_eh_unwind_507670_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 04BCh
jmp near ptr sub_506c30
_eh_handler_507670:
mov eax, offset _eh_funcinfo_507670
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

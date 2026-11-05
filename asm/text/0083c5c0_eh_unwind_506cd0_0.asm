.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntityD2Ev:near
extern _ZN22CAEFrontendAudioEntityD2Ev:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_506cd0:byte
extern sub_506c30:near
extern sub_506cc0:near
public _eh_unwind_506cd0_0
public _eh_unwind_506cd0_1
public _eh_unwind_506cd0_2
public _eh_unwind_506cd0_3
public _eh_handler_506cd0
.text segment byte public use32 'CODE'
_eh_unwind_506cd0_0:
mov ecx, dword ptr [ebp - 010h]
add ecx, 0B4h
jmp near ptr _ZN22CAEFrontendAudioEntityD2Ev
_eh_unwind_506cd0_1:
mov ecx, dword ptr [ebp - 010h]
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntityD2Ev
_eh_unwind_506cd0_2:
mov ecx, dword ptr [ebp - 010h]
add ecx, 04BCh
jmp near ptr sub_506c30
_eh_unwind_506cd0_3:
mov ecx, dword ptr [ebp - 010h]
add ecx, 01E38h
jmp near ptr sub_506cc0
_eh_handler_506cd0:
mov eax, offset _eh_funcinfo_506cd0
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

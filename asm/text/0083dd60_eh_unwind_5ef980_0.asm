.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPedAttractorPool__release:near
extern ___CxxFrameHandler:near
extern _eh_funcinfo_5ef980:byte
public _eh_unwind_5ef980_0
public _eh_unwind_5ef980_1
public _eh_unwind_5ef980_2
public _eh_unwind_5ef980_3
public _eh_unwind_5ef980_4
public _eh_unwind_5ef980_5
public _eh_unwind_5ef980_6
public _eh_unwind_5ef980_7
public _eh_unwind_5ef980_8
public _eh_unwind_5ef980_9
public _eh_handler_5ef980
.text segment byte public use32 'CODE'
_eh_unwind_5ef980_0:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_1:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_2:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_3:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_4:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_5:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_6:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_7:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_8:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_unwind_5ef980_9:
mov eax, dword ptr [ebp + 0Ch]
push eax
call near ptr _CPedAttractorPool__release
pop ecx
ret
_eh_handler_5ef980:
mov eax, offset _eh_funcinfo_5ef980
jmp near ptr ___CxxFrameHandler
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

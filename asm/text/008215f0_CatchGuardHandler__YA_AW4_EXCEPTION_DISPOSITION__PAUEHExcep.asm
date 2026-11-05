.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___InternalCxxFrameHandler:near
public ?CatchGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUCatchGuardRN@@PAX2@Z
.text segment byte public use32 'CODE'
?CatchGuardHandler@@YA?AW4_EXCEPTION_DISPOSITION@@PAUEHExceptionRecord@@PAUCatchGuardRN@@PAX2@Z:
cld
mov eax, dword ptr [esp + 8]
push 0
push eax
push dword ptr [eax + 010h]
push dword ptr [eax + 8]
push 0
push dword ptr [esp + 020h]
push dword ptr [eax + 0Ch]
push dword ptr [esp + 020h]
call near ptr ___InternalCxxFrameHandler
add esp, 020h
ret
.text ends
end

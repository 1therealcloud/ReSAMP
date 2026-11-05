.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@:byte
extern _ZN12CTaskComplexD2Ev:near
public ??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz
.text segment byte public use32 'CODE'
??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz:
mov dword ptr [ecx], offset ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end

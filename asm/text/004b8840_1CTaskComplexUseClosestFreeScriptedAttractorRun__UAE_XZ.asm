.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz:near
extern ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@:byte
public ??1CTaskComplexUseClosestFreeScriptedAttractorRun@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskComplexUseClosestFreeScriptedAttractorRun@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@
jmp near ptr ??1CTaskComplexUseClosestFreeScriptedAttractor@@UAE@Xz
db 090h,090h,090h,090h,090h
.text ends
end

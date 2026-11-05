.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:near
extern ??_7CTaskComplexUseClosestFreeScriptedAttractorSprint@@6B@:byte
public ??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ:
push esi
push 0
mov esi, ecx
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractorSprint@@6B@
mov dword ptr [esi + 0Ch], 7
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end

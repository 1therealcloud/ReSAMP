.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:near
extern ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@:byte
public ??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ:
push esi
push 0
mov esi, ecx
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@
mov dword ptr [esi + 0Ch], 6
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
public ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractor@@6B@
mov dword ptr [esi + 0Ch], 4
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end

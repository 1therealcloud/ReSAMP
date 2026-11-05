.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CScriptedEffectPairC2Ev
.text segment byte public use32 'CODE'
_ZN19CScriptedEffectPairC2Ev:
mov eax, ecx
or ecx, 0FFFFFFFFh
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 01Ch], ecx
mov byte ptr [eax + 020h], 0
ret
db 090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CScriptedEffectPair5FlushEv
.text segment byte public use32 'CODE'
_ZN19CScriptedEffectPair5FlushEv:
or eax, 0FFFFFFFFh
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 01Ch], eax
mov byte ptr [ecx + 020h], 0
ret
db 090h,090h,090h,090h
.text ends
end

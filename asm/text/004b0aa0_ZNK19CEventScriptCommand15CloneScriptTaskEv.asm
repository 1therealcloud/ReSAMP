.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK19CEventScriptCommand15CloneScriptTaskEv
public loc_4b0aae
.text segment byte public use32 'CODE'
_ZNK19CEventScriptCommand15CloneScriptTaskEv:
mov ecx, dword ptr [ecx + 010h]
xor eax, eax
test ecx, ecx
je short loc_4b0aae
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 4]
loc_4b0aae:
ret
db 090h
.text ends
end

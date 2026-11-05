.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN11CTheScripts39WipeLocalVariableMemoryForMissionScriptEv
.text segment byte public use32 'CODE'
_ZN11CTheScripts39WipeLocalVariableMemoryForMissionScriptEv:
push edi
mov ecx, 0400h
xor eax, eax
mov edi, offset _ZN11CTheScripts31LocalVariablesForCurrentMissionE
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

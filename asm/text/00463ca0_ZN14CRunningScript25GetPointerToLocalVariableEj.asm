.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript25GetPointerToLocalVariableEj
public loc_463cb8
.text segment byte public use32 'CODE'
_ZN14CRunningScript25GetPointerToLocalVariableEj:
mov al, byte ptr [ecx + 0DCh]
test al, al
mov eax, dword ptr [esp + 4]
je short loc_463cb8
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
ret 4
loc_463cb8:
lea eax, [ecx + eax*4 + 03Ch]
ret 4
db 090h
.text ends
end

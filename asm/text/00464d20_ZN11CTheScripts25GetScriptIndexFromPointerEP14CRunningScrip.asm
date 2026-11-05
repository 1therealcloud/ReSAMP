.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts12ScriptsArrayE:byte
public _ZN11CTheScripts25GetScriptIndexFromPointerEP14CRunningScript
.text segment byte public use32 'CODE'
_ZN11CTheScripts25GetScriptIndexFromPointerEP14CRunningScript:
mov ecx, dword ptr [esp + 4]
sub ecx, offset _ZN11CTheScripts12ScriptsArrayE
mov eax, 092492493h
imul ecx
mov eax, edx
add eax, ecx
sar eax, 7
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
ret
.text ends
end

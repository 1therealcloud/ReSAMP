.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN26CPedScriptedTaskRecordDataC2Ev
.text segment byte public use32 'CODE'
_ZN26CPedScriptedTaskRecordDataC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], 3
ret
db 090h,090h,090h,090h,090h
.text ends
end

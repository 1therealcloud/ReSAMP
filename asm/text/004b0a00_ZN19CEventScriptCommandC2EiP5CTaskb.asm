.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV19CEventScriptCommand:byte
public _ZN19CEventScriptCommandC2EiP5CTaskb
.text segment byte public use32 'CODE'
_ZN19CEventScriptCommandC2EiP5CTaskb:
mov edx, dword ptr [esp + 8]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 0Ch], ecx
mov cl, byte ptr [esp + 0Ch]
mov dword ptr [eax], offset _ZTV19CEventScriptCommand
mov dword ptr [eax + 010h], edx
mov byte ptr [eax + 014h], cl
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

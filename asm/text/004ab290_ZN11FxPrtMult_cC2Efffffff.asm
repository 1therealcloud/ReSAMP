.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxPrtMult_cC2Efffffff
.text segment byte public use32 'CODE'
_ZN11FxPrtMult_cC2Efffffff:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], ecx
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

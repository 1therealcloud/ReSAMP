.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7D11E0
.text segment byte public use32 'CODE'
_sub_7D11E0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 070h]
or ecx, 0100000h
mov dword ptr [eax + 070h], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 05Ch], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

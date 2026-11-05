.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera17SetNearClipScriptEf
.text segment byte public use32 'CODE'
_ZN7CCamera17SetNearClipScriptEf:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0138h], eax
mov byte ptr [ecx + 031h], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

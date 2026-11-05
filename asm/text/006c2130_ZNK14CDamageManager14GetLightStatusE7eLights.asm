.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK14CDamageManager14GetLightStatusE7eLights
.text segment byte public use32 'CODE'
_ZNK14CDamageManager14GetLightStatusE7eLights:
mov eax, ecx
mov eax, dword ptr [eax + 010h]
xor ecx, ecx
mov cl, byte ptr [esp + 4]
shl cl, 1
shr eax, cl
and eax, 3
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41BF50
.text segment byte public use32 'CODE'
_sub_41BF50:
mov eax, dword ptr [esp + 4]
movzx ecx, byte ptr [eax + 03DDh]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_420E00
.text segment byte public use32 'CODE'
_sub_420E00:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 04A0h], eax
ret 4
db 090h,090h,090h
.text ends
end

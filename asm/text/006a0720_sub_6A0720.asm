.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A0720
.text segment byte public use32 'CODE'
_sub_6A0720:
mov eax, dword ptr [ecx + 05Ch]
mov ecx, dword ptr [esp + 4]
mov edx, 1
shl edx, cl
test dword ptr [eax + 0310h], edx
setne al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end

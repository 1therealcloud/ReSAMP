.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_416150
.text segment byte public use32 'CODE'
_sub_416150:
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

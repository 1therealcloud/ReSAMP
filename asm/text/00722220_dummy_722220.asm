.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_722220
.text segment byte public use32 'CODE'
dummy_722220:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end

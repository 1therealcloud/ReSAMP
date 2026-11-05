.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_617C10
.text segment byte public use32 'CODE'
dummy_617C10:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 018h], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexFollowPedFootsteps__m18
.text segment byte public use32 'CODE'
CTaskComplexFollowPedFootsteps__m18:
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 018h]
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

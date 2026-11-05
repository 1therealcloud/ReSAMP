.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexFollowPatrolRoute__m28
public loc_66bb0c
.text segment byte public use32 'CODE'
CTaskComplexFollowPatrolRoute__m28:
test byte ptr [ecx + 020h], 3
jne short loc_66bb0c
mov eax, dword ptr [ecx + 8]
ret 4
loc_66bb0c:
mov eax, dword ptr [ecx]
mov word ptr [ecx + 012h], 0
jmp dword ptr [eax + 024h]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

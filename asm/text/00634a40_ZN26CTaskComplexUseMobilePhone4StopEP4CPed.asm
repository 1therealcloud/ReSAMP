.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN26CTaskComplexUseMobilePhone4StopEP4CPed
public loc_634a59
.text segment byte public use32 'CODE'
_ZN26CTaskComplexUseMobilePhone4StopEP4CPed:
mov al, byte ptr [ecx + 01Dh]
test al, al
jne short loc_634a59
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
push 0
push 0
push edx
mov byte ptr [ecx + 01Dh], 1
call dword ptr [eax + 018h]
loc_634a59:
ret 4
db 090h,090h,090h,090h
.text ends
end

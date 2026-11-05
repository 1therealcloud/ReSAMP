.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CRunningScript9IsPedDeadEP4CPed
public loc_464d8e
.text segment byte public use32 'CODE'
_ZN14CRunningScript9IsPedDeadEP4CPed:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0530h]
cmp eax, 037h
je short loc_464d8e
cmp eax, 036h
je short loc_464d8e
cmp eax, 038h
je short loc_464d8e
xor al, al
ret 4
loc_464d8e:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

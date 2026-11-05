.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
.text segment byte public use32 'CODE'
_ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [ecx + eax*4 + 8]
ret 4
db 090h,090h,090h,090h,090h
.text ends
end

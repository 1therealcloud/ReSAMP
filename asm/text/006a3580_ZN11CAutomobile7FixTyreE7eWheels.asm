.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager14SetWheelStatusEij:near
public _ZN11CAutomobile7FixTyreE7eWheels
.text segment byte public use32 'CODE'
_ZN11CAutomobile7FixTyreE7eWheels:
mov eax, dword ptr [esp + 4]
push 0
push eax
add ecx, 05A0h
call near ptr _ZN14CDamageManager14SetWheelStatusEij
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix6RotateEfff:near
public sub_541e90
.text segment byte public use32 'CODE'
sub_541e90:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 8]
push edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push edx
push eax
call near ptr _ZN7CMatrix6RotateEfff
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

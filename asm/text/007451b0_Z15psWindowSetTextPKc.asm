.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetWindowTextA@8:byte
extern unk_c17054:byte
public _Z15psWindowSetTextPKc
.text segment byte public use32 'CODE'
_Z15psWindowSetTextPKc:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [ecx]
push eax
push edx
call dword ptr ds:[__imp__SetWindowTextA@8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

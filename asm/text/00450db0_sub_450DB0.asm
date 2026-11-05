.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_44dd10:near
public _sub_450DB0
.text segment byte public use32 'CODE'
_sub_450DB0:
mov eax, dword ptr [ecx + 03C7Ch]
mov edx, dword ptr [ecx + 03C78h]
push eax
mov eax, dword ptr [ecx + 03C74h]
push edx
mov edx, dword ptr [ecx + 03C70h]
push eax
push edx
call near ptr sub_44dd10
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

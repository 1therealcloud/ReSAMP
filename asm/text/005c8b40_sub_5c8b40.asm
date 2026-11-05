.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5c8af0:near
public sub_5c8b40
.text segment byte public use32 'CODE'
sub_5c8b40:
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx + 080h], 0
jmp near ptr sub_5c8af0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

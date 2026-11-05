.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ea9e0
.text segment byte public use32 'CODE'
sub_7ea9e0:
mov eax, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 028h]
push ecx
call dword ptr [eax + 024h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

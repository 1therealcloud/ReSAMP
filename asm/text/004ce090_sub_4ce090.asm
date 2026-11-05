.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ce090
.text segment byte public use32 'CODE'
sub_4ce090:
mov edx, dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 4]
sub eax, edx
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

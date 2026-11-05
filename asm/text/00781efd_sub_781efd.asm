.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_781efd
public loc_781f10
.text segment byte public use32 'CODE'
sub_781efd:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_781f10
mov eax, dword ptr [eax + 4]
sub eax, dword ptr [ecx + 4]
neg eax
sbb eax, eax
inc eax
loc_781f10:
ret 4
.text ends
end

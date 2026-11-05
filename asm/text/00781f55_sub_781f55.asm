.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_781f55
public loc_781f61
public loc_781f66
.text segment byte public use32 'CODE'
sub_781f55:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jne short loc_781f61
xor eax, eax
jmp short loc_781f66
loc_781f61:
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
loc_781f66:
ret 4
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_781f36
public loc_781f49
public loc_781f52
.text segment byte public use32 'CODE'
sub_781f36:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_781f49
push dword ptr [esp + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
jmp short loc_781f52
loc_781f49:
xor eax, eax
cmp dword ptr [esp + 8], eax
sete al
loc_781f52:
ret 8
.text ends
end

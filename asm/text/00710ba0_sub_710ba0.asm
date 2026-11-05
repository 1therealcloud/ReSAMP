.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6a16c:byte
public sub_710ba0
public loc_710bb0
public loc_710bbb
public loc_710bbd
.text segment byte public use32 'CODE'
sub_710ba0:
mov eax, dword ptr ds:[unk_c6a16c]
test eax, eax
je short loc_710bbb
mov ecx, dword ptr [esp + 4]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_710bb0:
cmp dword ptr [eax], ecx
je short loc_710bbd
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_710bb0
loc_710bbb:
xor eax, eax
loc_710bbd:
ret
db 090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_78589b
public loc_7858aa
public loc_7858ae
.text segment byte public use32 'CODE'
sub_78589b:
mov eax, dword ptr [esp + 4]
cmp dword ptr [esp + 8], eax
jbe short loc_7858aa
or eax, 0FFFFFFFFh
jmp short loc_7858ae
loc_7858aa:
sbb eax, eax
neg eax
loc_7858ae:
ret 0Ch
.text ends
end

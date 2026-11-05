.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a3ddb
public loc_7a3df0
.text segment byte public use32 'CODE'
sub_7a3ddb:
mov eax, dword ptr [ecx + 098h]
cmp dword ptr [eax + 024h], 1
mov eax, dword ptr [esp + 4]
jne short loc_7a3df0
or eax, 040000000h
loc_7a3df0:
ret 4
.text ends
end

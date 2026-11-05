.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CAESound24SetIndividualEnvironmentEtt
public loc_4ef2c4
.text segment byte public use32 'CODE'
_ZN8CAESound24SetIndividualEnvironmentEtt:
cmp word ptr [esp + 8], 0
je short loc_4ef2c4
mov ax, word ptr [esp + 4]
or word ptr [ecx + 056h], ax
ret 8
loc_4ef2c4:
mov edx, dword ptr [esp + 4]
not edx
and word ptr [ecx + 056h], dx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

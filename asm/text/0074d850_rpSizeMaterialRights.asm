.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSizeMaterialRights
public loc_74d868
.text segment byte public use32 'CODE'
__rpSizeMaterialRights:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_74d868
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_74d868
mov eax, 8
ret
loc_74d868:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end

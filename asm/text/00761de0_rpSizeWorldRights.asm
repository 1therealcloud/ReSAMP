.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSizeWorldRights
public loc_761df8
.text segment byte public use32 'CODE'
__rpSizeWorldRights:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 06Ch]
test eax, eax
je short loc_761df8
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_761df8
mov eax, 8
ret
loc_761df8:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end

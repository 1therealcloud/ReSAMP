.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSizeSectRights
public loc_761e98
.text segment byte public use32 'CODE'
__rpSizeSectRights:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 07Ch]
test eax, eax
je short loc_761e98
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_761e98
mov eax, 8
ret
loc_761e98:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end

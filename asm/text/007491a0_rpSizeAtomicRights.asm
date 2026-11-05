.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSizeAtomicRights
public loc_7491b8
.text segment byte public use32 'CODE'
__rpSizeAtomicRights:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 06Ch]
test eax, eax
je short loc_7491b8
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
je short loc_7491b8
mov eax, 8
ret
loc_7491b8:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end

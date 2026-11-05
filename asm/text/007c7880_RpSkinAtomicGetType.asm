.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpSkinAtomicGetType
public loc_7c7894
.text segment byte public use32 'CODE'
_RpSkinAtomicGetType:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 06Ch]
cmp dword ptr [eax + 02Ch], 0116h
jne short loc_7c7894
mov eax, dword ptr [eax + 030h]
ret
loc_7c7894:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

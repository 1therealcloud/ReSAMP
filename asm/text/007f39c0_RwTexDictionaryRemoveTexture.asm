.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwTexDictionaryRemoveTexture
public loc_7f39e3
.text segment byte public use32 'CODE'
_RwTexDictionaryRemoveTexture:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_7f39e3
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [eax + 4], 0
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 4], edx
loc_7f39e3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

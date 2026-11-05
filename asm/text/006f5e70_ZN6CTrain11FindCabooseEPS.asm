.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CTrain11FindCabooseEPS_
public loc_6f5e80
public loc_6f5e8c
.text segment byte public use32 'CODE'
_ZN6CTrain11FindCabooseEPS_:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 05D4h]
test ecx, ecx
je short loc_6f5e8c
mov edi, edi
loc_6f5e80:
mov eax, ecx
mov ecx, dword ptr [eax + 05D4h]
test ecx, ecx
jne short loc_6f5e80
loc_6f5e8c:
ret
db 090h,090h,090h
.text ends
end

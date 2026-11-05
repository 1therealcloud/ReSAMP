.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow
public loc_705b4b
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow:
cmp byte ptr [ecx], 0
je short loc_705b4b
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 0134h], 0
mov dword ptr [eax], 0
loc_705b4b:
ret 4
db 090h,090h
.text ends
end

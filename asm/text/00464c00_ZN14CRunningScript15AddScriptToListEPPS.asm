.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CRunningScript15AddScriptToListEPPS_
public loc_464c18
.text segment byte public use32 'CODE'
_ZN14CRunningScript15AddScriptToListEPPS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], 0
mov edx, dword ptr [eax]
test edx, edx
je short loc_464c18
mov dword ptr [edx + 4], ecx
loc_464c18:
mov dword ptr [eax], ecx
ret 4
db 090h,090h,090h
.text ends
end

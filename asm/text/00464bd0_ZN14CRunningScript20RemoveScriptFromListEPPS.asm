.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CRunningScript20RemoveScriptFromListEPPS_
public loc_464bdd
public loc_464be5
public loc_464bf1
.text segment byte public use32 'CODE'
_ZN14CRunningScript20RemoveScriptFromListEPPS_:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_464bdd
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
jmp short loc_464be5
loc_464bdd:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], eax
loc_464be5:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_464bf1
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], ecx
loc_464bf1:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_8702E8__m28
public loc_675c0a
public loc_675c1b
.text segment byte public use32 'CODE'
CTask_8702E8__m28:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_675c0a
ret 4
loc_675c0a:
mov eax, dword ptr [eax + 01Ch]
test eax, eax
je short loc_675c1b
mov edx, dword ptr [esp + 4]
mov dword ptr [edx + 0128h], eax
loc_675c1b:
mov eax, dword ptr [ecx + 8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

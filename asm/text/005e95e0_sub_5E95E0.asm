.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E95E0
public loc_5e95f4
.text segment byte public use32 'CODE'
_sub_5E95E0:
mov al, byte ptr [esp + 8]
test al, al
je short loc_5e95f4
mov eax, dword ptr [ecx + 048h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
ret 0Ch
loc_5e95f4:
mov edx, dword ptr [ecx + 044h]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
ret 0Ch
.text ends
end

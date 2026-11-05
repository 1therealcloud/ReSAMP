.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventVehicleDamage__m28
public loc_4b1a8e
.text segment byte public use32 'CODE'
CEventVehicleDamage__m28:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_4b1a8e
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_4b1a8e
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_4b1a8e
mov eax, ecx
loc_4b1a8e:
ret
db 090h
.text ends
end

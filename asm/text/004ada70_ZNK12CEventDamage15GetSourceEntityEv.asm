.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CEventDamage15GetSourceEntityEv
public loc_4ada8e
.text segment byte public use32 'CODE'
_ZNK12CEventDamage15GetSourceEntityEv:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4ada8e
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_4ada8e
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_4ada8e
mov eax, ecx
loc_4ada8e:
ret
db 090h
.text ends
end

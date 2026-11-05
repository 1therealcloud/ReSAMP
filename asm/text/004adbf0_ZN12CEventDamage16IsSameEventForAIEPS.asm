.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CEventDamage16IsSameEventForAIEPS_
public loc_4adc09
.text segment byte public use32 'CODE'
_ZN12CEventDamage16IsSameEventForAIEPS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 014h]
cmp edx, dword ptr [eax + 014h]
jne short loc_4adc09
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, dword ptr [eax + 01Ch]
jne short loc_4adc09
mov al, 1
ret 4
loc_4adc09:
xor al, al
ret 4
db 090h,090h
.text ends
end

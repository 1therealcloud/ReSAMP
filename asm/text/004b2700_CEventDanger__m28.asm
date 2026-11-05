.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventDanger__m28
public loc_4b2708
public loc_4b2724
.text segment byte public use32 'CODE'
CEventDanger__m28:
mov eax, dword ptr [ecx + 014h]
test eax, eax
jne short loc_4b2708
ret
loc_4b2708:
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
je short loc_4b2724
cmp cl, 2
jne short loc_4b2724
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_4b2724
mov eax, ecx
loc_4b2724:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

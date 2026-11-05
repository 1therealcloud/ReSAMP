.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventPotentialGetRunOver__m28
public loc_4ae23e
.text segment byte public use32 'CODE'
CEventPotentialGetRunOver__m28:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4ae23e
mov eax, dword ptr [eax + 0460h]
ret
loc_4ae23e:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

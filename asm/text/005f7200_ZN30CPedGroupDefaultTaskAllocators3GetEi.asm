.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE:byte
extern _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE:byte
extern _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE:byte
extern _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE:byte
extern _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE:byte
extern _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE:byte
public _ZN30CPedGroupDefaultTaskAllocators3GetEi
public loc_5f7212
public loc_5f7218
public loc_5f721e
public loc_5f7224
public loc_5f722a
public loc_5f7230
public loc_5f7235
public loc_5f7238
.text segment byte public use32 'CODE'
_ZN30CPedGroupDefaultTaskAllocators3GetEi:
mov ecx, dword ptr [esp + 4]
xor eax, eax
cmp ecx, 5
db 077h,02Ah ; ja 0x5f7235
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x5f7238]
dd offset loc_5f7238
loc_5f7212:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators26ms_followAnyMeansAllocatorE
ret
loc_5f7218:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators25ms_followLimitedAllocatorE
ret
loc_5f721e:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE
ret
loc_5f7224:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators16ms_chatAllocatorE
ret
loc_5f722a:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators18ms_randomAllocatorE
ret
loc_5f7230:
mov eax, offset _ZN30CPedGroupDefaultTaskAllocators26ms_sitInLeaderCarAllocatorE
loc_5f7235:
ret
mov edi, edi
loc_5f7238:
dd offset loc_5f7212
dd offset loc_5f7218
dd offset loc_5f721e
dd offset loc_5f7224
dd offset loc_5f7230
dd offset loc_5f722a
.text ends
end

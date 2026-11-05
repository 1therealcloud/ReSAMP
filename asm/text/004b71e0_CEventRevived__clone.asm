.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern __vt__CEventRevived:byte
public CEventRevived__clone
public loc_4b71fe
.text segment byte public use32 'CODE'
CEventRevived__clone:
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b71fe
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset __vt__CEventRevived
ret
loc_4b71fe:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

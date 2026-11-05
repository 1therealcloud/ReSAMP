.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _ZTV11CEventInAir:byte
public _ZNK11CEventInAir5CloneEv
public loc_4b76be
.text segment byte public use32 'CODE'
_ZNK11CEventInAir5CloneEv:
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b76be
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _ZTV11CEventInAir
ret
loc_4b76be:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _vmt_CEvent_85B5D0:byte
public dummy_4B7920
public loc_4b794e
.text segment byte public use32 'CODE'
dummy_4B7920:
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b794e
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov byte ptr [eax + 0Ch], 1
mov word ptr [eax + 0Eh], 0C8h
mov word ptr [eax + 010h], 0FFFFh
mov dword ptr [eax], offset _vmt_CEvent_85B5D0
ret
loc_4b794e:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

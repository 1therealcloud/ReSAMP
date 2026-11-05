.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _vmt_CEvent_85B4C8:byte
public dummy_4B7810
public loc_4b7838
.text segment byte public use32 'CODE'
dummy_4B7810:
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b7838
fld dword ptr [esi + 0Ch]
mov dword ptr [eax + 4], ecx
fstp dword ptr [eax + 0Ch]
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _vmt_CEvent_85B4C8
pop esi
ret
loc_4b7838:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h
.text ends
end

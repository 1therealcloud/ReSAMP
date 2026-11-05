.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
extern _vmt_CEvent_85B488:byte
public CEvent_85B488__clone
public loc_4b7800
.text segment byte public use32 'CODE'
CEvent_85B488__clone:
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
xor ecx, ecx
cmp eax, ecx
je short loc_4b7800
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
lea ecx, [esi + 0Ch]
mov dword ptr [eax], offset _vmt_CEvent_85B488
push edi
mov edi, dword ptr [ecx]
lea edx, [eax + 0Ch]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
add esi, 018h
mov ecx, dword ptr [esi]
lea edx, [eax + 018h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esi + 8]
pop edi
mov dword ptr [edx + 8], ecx
pop esi
ret
loc_4b7800:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

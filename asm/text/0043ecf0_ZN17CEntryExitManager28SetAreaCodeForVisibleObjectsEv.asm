.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN17CEntryExitManager14ms_oldAreaCodeE:byte
extern _ZN17CEntryExitManager20ms_visibleEntityListE:byte
extern _ZN17CEntryExitManager21ms_numVisibleEntitiesE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN9CRenderer19GetObjectsInFrustumEPP7CEntityfP11RwMatrixTag:near
extern unk_c8e1c8:byte
public _ZN17CEntryExitManager28SetAreaCodeForVisibleObjectsEv
public loc_43ed26
public loc_43ed58
public loc_43ed5f
public loc_43ed6a
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager28SetAreaCodeForVisibleObjectsEv:
push ebp
push esi
push edi
push 0
mov edi, offset unk_c8e1c8
push 040C00000h
push edi
call near ptr _ZN9CRenderer19GetObjectsInFrustumEPP7CEntityfP11RwMatrixTag
push -1
mov esi, eax
call near ptr _Z13FindPlayerPedi
xor edx, edx
add esp, 010h
test esi, esi
mov ebp, eax
mov dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE], edx
je short loc_43ed6a
push ebx
mov ebx, dword ptr ds:[_ZN5CGame8currAreaE]
loc_43ed26:
dec esi
cmp edx, 020h
jge short loc_43ed5f
mov ecx, dword ptr [edi]
movzx eax, byte ptr [ecx + 02Fh]
cmp eax, ebx
jne short loc_43ed58
cmp ecx, ebp
je short loc_43ed58
mov dword ptr [edx*4 + _ZN17CEntryExitManager20ms_visibleEntityListE], ecx
inc edx
mov dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE], edx
mov byte ptr [ecx + 02Fh], 0Dh
mov edx, dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE]
mov ebx, dword ptr ds:[_ZN5CGame8currAreaE]
loc_43ed58:
add edi, 4
test esi, esi
jne short loc_43ed26
loc_43ed5f:
mov dword ptr ds:[_ZN17CEntryExitManager14ms_oldAreaCodeE], ebx
pop ebx
pop edi
pop esi
pop ebp
ret
loc_43ed6a:
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
pop edi
pop esi
mov dword ptr ds:[_ZN17CEntryExitManager14ms_oldAreaCodeE], ecx
pop ebp
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

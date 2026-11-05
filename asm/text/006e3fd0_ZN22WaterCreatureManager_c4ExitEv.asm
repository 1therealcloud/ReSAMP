.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN6List_c9RemoveAllEv:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern unk_c1f930:byte
extern unk_c1f93c:byte
public _ZN22WaterCreatureManager_c4ExitEv
public loc_6e3fe0
public loc_6e4012
public loc_6e4027
.text segment byte public use32 'CODE'
_ZN22WaterCreatureManager_c4ExitEv:
push ebp
mov ebp, ecx
push esi
mov esi, dword ptr [ebp + 01A0Ch]
test esi, esi
je short loc_6e4027
push edi
nop
loc_6e3fe0:
mov edi, dword ptr [esi + 4]
push esi
mov ecx, offset unk_c1f93c
call near ptr _ZN6List_c10RemoveItemEP10ListItem_c
push esi
mov ecx, offset unk_c1f930
call near ptr _ZN6List_c7AddItemEP10ListItem_c
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 8]
add esp, 4
test ecx, ecx
je short loc_6e4012
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_6e4012:
mov dword ptr [esi + 8], 0
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
test edi, edi
mov esi, edi
jne short loc_6e3fe0
pop edi
loc_6e4027:
pop esi
lea ecx, [ebp + 01A00h]
pop ebp
jmp near ptr _ZN6List_c9RemoveAllEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

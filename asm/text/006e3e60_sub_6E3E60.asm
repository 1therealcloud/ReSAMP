.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6List_c10RemoveItemEP10ListItem_c:near
extern _ZN6List_c7AddItemEP10ListItem_c:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern unk_c1f930:byte
extern unk_c1f93c:byte
public _sub_6E3E60
public loc_6e3e92
.text segment byte public use32 'CODE'
_sub_6E3E60:
push esi
mov esi, ecx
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
je short loc_6e3e92
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_6e3e92:
mov dword ptr [esi + 8], 0
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

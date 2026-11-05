.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv:near
extern _ZN18CVisibilityPlugins19SetFrameHierarchyIdEP7RwFramei:near
public _ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation
public loc_4c5473
public loc_4c54b5
public loc_4c54c2
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation:
sub esp, 8
push ebp
push esi
mov esi, dword ptr [esp + 014h]
cmp dword ptr [esi], 0
mov ebp, ecx
je short loc_4c54c2
push edi
mov edi, esi
loc_4c5473:
test byte ptr [esi + 8], 1
jne short loc_4c54b5
mov eax, dword ptr [esi]
mov edx, dword ptr [ebp + 01Ch]
lea ecx, [esp + 0Ch]
push ecx
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edx + 4]
push offset _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv
push eax
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 01Ch]
add esp, 0Ch
test eax, eax
je short loc_4c54b5
mov ecx, dword ptr [esi + 4]
push ecx
push eax
call near ptr _ZN18CVisibilityPlugins19SetFrameHierarchyIdEP7RwFramei
add esp, 8
loc_4c54b5:
mov eax, dword ptr [edi + 0Ch]
add edi, 0Ch
test eax, eax
mov esi, edi
jne short loc_4c5473
pop edi
loc_4c54c2:
pop esi
pop ebp
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end

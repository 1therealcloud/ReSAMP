.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
extern strcasecmp:near
public _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv
public loc_4c5323
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
mov edi, dword ptr [esp + 014h]
add esp, 4
test eax, eax
jne short loc_4c5323
push esi
call near ptr _Z16GetFrameNodeNameP7RwFrame
mov ecx, dword ptr [edi]
push eax
push ecx
call near ptr strcasecmp
add esp, 0Ch
test eax, eax
jne short loc_4c5323
mov dword ptr [edi + 4], esi
pop edi
pop esi
ret
loc_4c5323:
push edi
push offset _ZN15CClumpModelInfo28FindFrameFromNameWithoutIdCBEP7RwFramePv
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov ecx, dword ptr [edi + 4]
add esp, 0Ch
xor eax, eax
test ecx, ecx
setne al
pop edi
dec eax
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

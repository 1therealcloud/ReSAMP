.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
public _ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv
public loc_4c5371
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [edi]
add esp, 4
cmp ecx, eax
jne short loc_4c5371
mov dword ptr [edi + 4], esi
pop edi
xor eax, eax
pop esi
ret
loc_4c5371:
push edi
push offset _ZN15CClumpModelInfo17FindFrameFromIdCBEP7RwFramePv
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
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame:near
public _ZN15CClumpModelInfo16FillFrameArrayCBEP7RwFramePv
public loc_4c53a9
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo16FillFrameArrayCBEP7RwFramePv:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN18CVisibilityPlugins19GetFrameHierarchyIdEP7RwFrame
mov ecx, dword ptr [esp + 010h]
add esp, 4
test eax, eax
jle short loc_4c53a9
mov dword ptr [ecx + eax*4], esi
loc_4c53a9:
push ecx
push offset _ZN15CClumpModelInfo16FillFrameArrayCBEP7RwFramePv
push esi
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end

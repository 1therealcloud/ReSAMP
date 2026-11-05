.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_GRASSHOUSE:byte
extern _ZN18CVisibilityPlugins12RenderEntityEPvf:near
extern _ZN18CVisibilityPlugins17m_alphaEntityListE:byte
extern _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE:byte
extern _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE:byte
extern _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_:near
public _ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf
public loc_7345c6
public loc_7345e8
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins26InsertEntityIntoSortedListEP7CEntityf:
sub esp, 018h
mov ecx, dword ptr [esp + 020h]
push esi
mov esi, dword ptr [esp + 020h]
movsx edx, word ptr [esi + 022h]
mov dword ptr [esp + 0Ch], ecx
movzx ecx, word ptr ds:[MI_GRASSHOUSE]
cmp edx, ecx
mov eax, offset _ZN18CVisibilityPlugins12RenderEntityEPvf
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], eax
jne short loc_7345c6
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 014h], eax
lea eax, [esp + 010h]
push eax
mov ecx, offset _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
je short loc_7345c6
mov al, 1
pop esi
add esp, 018h
ret
loc_7345c6:
test dword ptr [esi + 01Ch], 0100000h
je short loc_7345e8
lea ecx, [esp + 4]
push ecx
mov ecx, offset _ZN18CVisibilityPlugins27m_alphaUnderwaterEntityListE
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
setne al
pop esi
add esp, 018h
ret
loc_7345e8:
lea edx, [esp + 4]
push edx
mov ecx, offset _ZN18CVisibilityPlugins17m_alphaEntityListE
call near ptr _ZN9CLinkListIN18CVisibilityPlugins15AlphaObjectInfoEE12InsertSortedERKS1_
test eax, eax
setne al
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
public _ZN25CCustomBuildingDNPipeline33pluginExtraVertColourDestructorCBEPvii
public loc_5d6d57
public loc_5d6d7b
.text segment byte public use32 'CODE'
_ZN25CCustomBuildingDNPipeline33pluginExtraVertColourDestructorCBEPvii:
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [eax + esi*1]
test eax, eax
je short loc_5d6d57
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov ecx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
add esp, 4
mov dword ptr [ecx + esi*1], 0
loc_5d6d57:
mov edx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov eax, dword ptr [edx + esi*1 + 4]
test eax, eax
je short loc_5d6d7b
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
add esp, 4
mov dword ptr [eax + esi*1 + 4], 0
loc_5d6d7b:
mov eax, esi
pop esi
ret
db 090h
.text ends
end

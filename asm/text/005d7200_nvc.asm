.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CCustomBuildingDNPipeline11ObjPipelineE:byte
extern _ZN25CCustomBuildingDNPipeline15m_bCameraChangeE:byte
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern _ZN25CCustomBuildingDNPipeline19m_AtmDNWorkingIndexE:byte
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
extern sub_5d6850:near
extern unk_858c24:byte
extern unk_858c58:byte
public nvc
public loc_5d7248
public loc_5d7285
public loc_5d7299
public loc_5d729a
.text segment byte public use32 'CODE'
nvc:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je near ptr loc_5d729a
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline11ObjPipelineE]
cmp eax, dword ptr [ecx + 06Ch]
jne near ptr loc_5d729a
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov edx, dword ptr [ecx + 018h]
fld dword ptr [edx + eax*1 + 8]
push esi
mov esi, dword ptr [esp + 0Ch]
fsub dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
fabs
fst dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
je short loc_5d7248
test esi, esi
je short loc_5d7299
loc_5d7248:
mov eax, 024924925h
mul ecx
mov eax, ecx
sub eax, edx
shr eax, 1
add eax, edx
mov edx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline15m_bCameraChangeE]
shr eax, 6
and eax, 0Fh
cmp eax, edx
je short loc_5d7285
mov eax, dword ptr ds:[_ZN25CCustomBuildingDNPipeline19m_AtmDNWorkingIndexE]
test eax, eax
jne short loc_5d7285
test esi, esi
jne short loc_5d7285
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_5d7299
loc_5d7285:
mov edx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
pop esi
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 4], ecx
jmp near ptr sub_5d6850
loc_5d7299:
pop esi
loc_5d729a:
ret
db 090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern RpSkinGetVertexBoneWeights:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z17Get2DEffectAtomicP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25GetAnimHierarchyFromClumpP7RpClump:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN14CBaseModelInfo19AddTexDictionaryRefEv:near
extern _ZN18CVisibilityPlugins17SetClumpModelInfoEP7RpClumpP15CClumpModelInfo:near
extern _atomicSetupLightingCB:near
extern _setAtomicHAnimHierarchyCB:near
extern fOne:byte
extern g2dEffectPluginOffset:byte
extern unk_858f08:byte
public _ZN15CClumpModelInfo8SetClumpEP7RpClump
public loc_4c4f9c
public loc_4c4f9e
public loc_4c4fa1
public loc_4c4fcd
public loc_4c4fcf
public loc_4c4fd2
public loc_4c5002
public loc_4c5053
public loc_4c50b0
public loc_4c50f9
public loc_4c5101
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo8SetClumpEP7RpClump:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_4c4fa1
push eax
call near ptr _Z17Get2DEffectAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4c4fa1
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_4c4f9c
mov eax, dword ptr [eax]
jmp short loc_4c4f9e
loc_4c4f9c:
xor eax, eax
loc_4c4f9e:
sub byte ptr [edi + 0Dh], al
loc_4c4fa1:
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov dword ptr [edi + 01Ch], esi
je short loc_4c4fd2
push esi
call near ptr _Z17Get2DEffectAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4c4fd2
mov eax, dword ptr [eax + 018h]
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [edx + eax*1]
test eax, eax
je short loc_4c4fcd
mov eax, dword ptr [eax]
jmp short loc_4c4fcf
loc_4c4fcd:
xor eax, eax
loc_4c4fcf:
add byte ptr [edi + 0Dh], al
loc_4c4fd2:
mov eax, dword ptr [edi + 01Ch]
push edi
push eax
call near ptr _ZN18CVisibilityPlugins17SetClumpModelInfoEP7RpClumpP15CClumpModelInfo
add esp, 8
mov ecx, edi
call near ptr _ZN14CBaseModelInfo19AddTexDictionaryRefEv
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 038h]
cmp eax, -1
je short loc_4c5002
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 038h]
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
loc_4c5002:
push edi
push offset _atomicSetupLightingCB
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 010h
test eax, eax
je near ptr loc_4c5101
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je near ptr loc_4c5101
test byte ptr [edi + 013h], 2
je short loc_4c5053
push 0
push offset _setAtomicHAnimHierarchyCB
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
pop edi
pop esi
ret 4
loc_4c5053:
push ebx
push ebp
push esi
call near ptr _Z14GetFirstAtomicP7RpClump
mov eax, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 05Ch]
fld dword ptr [eax + 010h]
push esi
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [eax + 010h]
call near ptr _Z25GetAnimHierarchyFromClumpP7RpClump
mov ebx, eax
push ebx
push offset _setAtomicHAnimHierarchyCB
push esi
mov dword ptr [esp + 028h], ebx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
call near ptr _Z14GetFirstAtomicP7RpClump
mov esi, eax
mov edx, dword ptr [esi + 018h]
push edx
call near ptr RpSkinGeometryGetSkin
mov edi, dword ptr [esi + 018h]
mov ebp, eax
mov eax, dword ptr [edi + 014h]
add esp, 01Ch
xor esi, esi
test eax, eax
jle short loc_4c50f9
xor ebx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4c50b0:
push ebp
call near ptr RpSkinGetVertexBoneWeights
fld dword ptr [eax + ebx*1 + 4]
fadd dword ptr [eax + ebx*1]
add eax, ebx
add esp, 4
inc esi
fadd dword ptr [eax + 8]
add ebx, 010h
fadd dword ptr [eax + 0Ch]
fdivr dword ptr ds:[fOne]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld st(0)
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
fmul dword ptr [eax + 0Ch]
fstp dword ptr [eax + 0Ch]
mov eax, dword ptr [edi + 014h]
cmp esi, eax
jl short loc_4c50b0
mov ebx, dword ptr [esp + 014h]
loc_4c50f9:
pop ebp
mov dword ptr [ebx], 03000h
pop ebx
loc_4c5101:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z12RpClumpCloneP7RpClump:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z20RpAnimBlendClumpInitP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25GetAnimHierarchyFromClumpP7RpClump:near
extern _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation:near
extern _Z38RpAnimBlendCreateAnimationForHierarchyP16RpHAnimHierarchy:near
extern _ZN12CAnimManager12GetAnimationEjPK10CAnimBlock:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN14CBaseModelInfo6AddRefEv:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _setAtomicHAnimHierarchyCB:near
public _ZN15CClumpModelInfo14CreateInstanceEv
public loc_4c514e
public loc_4c51b8
public loc_4c51f1
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo14CreateInstanceEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
jne short loc_4c514e
xor eax, eax
pop esi
ret
loc_4c514e:
push edi
mov ecx, esi
call near ptr _ZN14CBaseModelInfo6AddRefEv
mov eax, dword ptr [esi + 01Ch]
push eax
call near ptr _Z12RpClumpCloneP7RpClump
mov edi, eax
push edi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 8
test eax, eax
je short loc_4c51b8
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_4c51b8
test byte ptr [esi + 013h], 2
jne short loc_4c51b8
push ebx
push edi
call near ptr _Z25GetAnimHierarchyFromClumpP7RpClump
mov ebx, eax
push ebx
push offset _setAtomicHAnimHierarchyCB
push edi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push ebx
call near ptr _Z38RpAnimBlendCreateAnimationForHierarchyP16RpHAnimHierarchy
mov edx, dword ptr [ebx + 020h]
push eax
push edx
call near ptr _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
add esp, 01Ch
mov dword ptr [ebx], 03000h
pop ebx
loc_4c51b8:
test byte ptr [esi + 013h], 1
je short loc_4c51f1
push edi
call near ptr _Z20RpAnimBlendClumpInitP7RpClump
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 4]
shl eax, 5
add eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
push eax
push ecx
call near ptr _ZN12CAnimManager12GetAnimationEjPK10CAnimBlock
add esp, 0Ch
test eax, eax
je short loc_4c51f1
push 03F800000h
push 2
push eax
push edi
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif
add esp, 010h
loc_4c51f1:
mov ecx, esi
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end

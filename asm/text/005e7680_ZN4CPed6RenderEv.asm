.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _RwEngineInstance:byte
extern _Z13RpClumpRenderP7RpClump:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN12CPostEffects20NightVisionSetLightsEv:near
extern _ZN12CPostEffects41InfraredVisionRestoreLightsForHeatObjectsEv:near
extern _ZN12CPostEffects45InfraredVisionStoreAndSetLightsForHeatObjectsEP4CPed:near
extern _ZN18CTaskSimpleJetPack13RenderJetPackEP4CPed:near
extern _ZN4CPed18ResetGunFlashAlphaEv:near
extern _ZN7CEntity6RenderEv:near
extern _ZN8CMirrors20bRenderingReflectionE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CPedIntelligence14GetTaskJetPackEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5e46d0:near
extern unk_858a10:byte
extern unk_858fe8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f118:byte
extern unk_c7c724:byte
public _ZN4CPed6RenderEv
public loc_5e769e
public loc_5e76be
public loc_5e76f1
public loc_5e778a
public loc_5e7798
public loc_5e779d
public loc_5e77c6
public loc_5e77cc
public loc_5e77e3
public loc_5e7808
public loc_5e780f
public loc_5e7825
public loc_5e7847
public loc_5e7875
public loc_5e787c
public loc_5e7921
public loc_5e7943
public loc_5e795c
public loc_5e796e
public loc_5e7970
.text segment byte public use32 'CODE'
_ZN4CPed6RenderEv:
sub esp, 014h
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 0598h]
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_5e769e
cmp eax, 1
jne short loc_5e76be
loc_5e769e:
mov ecx, dword ptr ds:[_RwEngineInstance]
lea eax, [esp + 0Ch]
push eax
push 01Eh
call dword ptr [ecx + 024h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 01Eh
call dword ptr [edx + 020h]
add esp, 010h
loc_5e76be:
mov al, byte ptr [ebp + 0474h]
mov ebx, 2
db 084h,0C3h ; test bl, al
jne near ptr loc_5e7970
mov al, byte ptr [ebp + 01Ch]
test al, al
js short loc_5e76f1
mov al, byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE]
test al, al
je near ptr loc_5e7970
cmp dword ptr ds:[unk_c7c724], ebx
je near ptr loc_5e7970
loc_5e76f1:
mov eax, dword ptr [ebp + 046Ch]
push esi
push edi
mov edi, 0100h
db 085h,0C7h ; test edi, eax
je near ptr loc_5e77e3
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je near ptr loc_5e77e3
mov eax, dword ptr [ebp + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_5e77e3
mov eax, dword ptr [ebp + 047Ch]
push 0338h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_5e77e3
mov eax, dword ptr [ebp + 046Ch]
test ah, 020h
je near ptr loc_5e796e
mov eax, dword ptr [ebp + 058Ch]
mov esi, dword ptr [eax + 0590h]
cmp esi, 9
je short loc_5e77e3
cmp dword ptr [eax + 0594h], ebx
je short loc_5e77e3
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_5e77e3
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_5e778a
lea ecx, [ebp + 4]
loc_5e778a:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_5e7798
add eax, 030h
jmp short loc_5e779d
loc_5e7798:
mov eax, offset unk_b6f02c
loc_5e779d:
push ecx
push eax
lea eax, [esp + 020h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_b6f118]
cmp esi, 5
jne short loc_5e77c6
fmul dword ptr ds:[unk_858a10]
jmp short loc_5e77cc
loc_5e77c6:
fmul dword ptr ds:[unk_858fe8]
loc_5e77cc:
fld st(0)
fmul st(0), st(1)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
je near ptr loc_5e796e
loc_5e77e3:
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je short loc_5e7808
push ebp
call near ptr _ZN12CPostEffects45InfraredVisionStoreAndSetLightsForHeatObjectsEP4CPed
add esp, 4
call near ptr _ZN12CPostEffects20NightVisionSetLightsEv
mov ecx, ebp
call near ptr _ZN7CEntity6RenderEv
call near ptr _ZN12CPostEffects41InfraredVisionRestoreLightsForHeatObjectsEv
jmp short loc_5e780f
loc_5e7808:
mov ecx, ebp
call near ptr _ZN7CEntity6RenderEv
loc_5e780f:
mov eax, dword ptr [ebp + 0480h]
test eax, eax
mov cl, 1
je short loc_5e7825
mov edx, dword ptr [eax + 034h]
test dh, 010h
jne short loc_5e7825
xor cl, cl
loc_5e7825:
mov eax, dword ptr [ebp + 04F4h]
test eax, eax
je short loc_5e787c
test cl, cl
je short loc_5e787c
test dword ptr [ebp + 040h], edi
je short loc_5e7847
mov ecx, dword ptr [ebp + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_5e787c
loc_5e7847:
mov ecx, dword ptr [ebp + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
jne short loc_5e787c
push ebp
call near ptr sub_5e46d0
add esp, 4
cmp word ptr [ebp + 0504h], 0
jg short loc_5e7875
cmp word ptr [ebp + 0508h], 0
jle short loc_5e787c
loc_5e7875:
mov ecx, ebp
call near ptr _ZN4CPed18ResetGunFlashAlphaEv
loc_5e787c:
mov eax, dword ptr [ebp + 04FCh]
test eax, eax
je near ptr loc_5e7921
mov ecx, dword ptr [ebp + 018h]
push ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov esi, eax
push 5
push esi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov ebx, eax
push esi
shl ebx, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edx, dword ptr [ebp + 04FCh]
add ebx, eax
mov eax, dword ptr [edx + 4]
push ebx
lea edi, [eax + 010h]
mov dword ptr [esp + 024h], eax
mov ecx, 010h
mov esi, ebx
rep movsd
push 1
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 034h]
push ecx
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 03DAC0831h
mov dword ptr [esp + 040h], 0
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 030h]
add eax, 040h
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esp + 040h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov ecx, dword ptr [ebp + 04FCh]
push ecx
call near ptr _Z13RpClumpRenderP7RpClump
add esp, 028h
loc_5e7921:
mov ecx, dword ptr [ebp + 047Ch]
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
test eax, eax
je short loc_5e7943
mov ecx, dword ptr [ebp + 047Ch]
push ebp
call near ptr _ZNK16CPedIntelligence14GetTaskJetPackEv
mov ecx, eax
call near ptr _ZN18CTaskSimpleJetPack13RenderJetPackEP4CPed
loc_5e7943:
or dword ptr [ebp + 0474h], 020000000h
mov ebp, dword ptr [ebp + 0598h]
test ebp, ebp
je short loc_5e795c
cmp ebp, 1
jne short loc_5e796e
loc_5e795c:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push 01Eh
call dword ptr [eax + 020h]
add esp, 8
loc_5e796e:
pop edi
pop esi
loc_5e7970:
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

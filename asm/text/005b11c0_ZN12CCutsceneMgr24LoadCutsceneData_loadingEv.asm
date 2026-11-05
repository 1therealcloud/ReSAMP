.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN11FxManager_c14CreateFxSystemEPcP11RwMatrixTagS2_h:near
extern _ZN12CCutsceneMgr18ms_numCutsceneObjsE:byte
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
extern _ZN12CCutsceneMgr20CreateCutsceneObjectEi:near
extern _ZN12CCutsceneMgr21ms_numLoadObjectNamesE:byte
extern _ZN12CCutsceneMgr25LoadCutsceneData_postloadEv:near
extern _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:near
extern _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:near
extern atoi:near
extern g_fx:byte
extern g_fxMan:byte
extern sub_5b0390:near
extern unk_8e4cd0:byte
extern unk_bc1dc4:byte
extern unk_bc2a30:byte
extern unk_bc2a34:byte
extern unk_bc2a68:byte
extern unk_bc31c0:byte
extern unk_bc3288:byte
extern unk_bc3f14:byte
extern unk_bc3ffc:byte
public _ZN12CCutsceneMgr24LoadCutsceneData_loadingEv
public loc_5b11d0
public loc_5b11f6
public loc_5b11fb
public loc_5b1220
public loc_5b123c
public loc_5b124b
public loc_5b1258
public loc_5b1272
public loc_5b1326
public loc_5b1342
public loc_5b1375
public loc_5b1390
public loc_5b13da
public loc_5b13dd
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr24LoadCutsceneData_loadingEv:
mov edx, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
sub esp, 05Ch
xor ecx, ecx
test edx, edx
push ebx
jle short loc_5b11fb
loc_5b11d0:
mov eax, dword ptr [ecx*4 + unk_bc31c0]
cmp eax, 012Ch
jl short loc_5b11f6
cmp eax, 013Fh
jg short loc_5b11f6
lea eax, [eax + eax*4]
cmp byte ptr [eax*4 + unk_8e4cd0], 1
jne near ptr loc_5b13dd
loc_5b11f6:
inc ecx
cmp ecx, edx
jl short loc_5b11d0
loc_5b11fb:
push ebp
push esi
push edi
call near ptr _ZN12CCutsceneMgr25LoadCutsceneData_postloadEv
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
xor esi, esi
test eax, eax
jle short loc_5b1258
mov ebx, dword ptr [esp + 010h]
mov edi, offset unk_bc3288
jmp short loc_5b1220
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b1220:
mov al, byte ptr [esi + unk_bc2a34]
test al, al
jne short loc_5b123c
mov ecx, dword ptr [esi*4 + unk_bc31c0]
push ecx
call near ptr _ZN12CCutsceneMgr20CreateCutsceneObjectEi
add esp, 4
mov ebx, eax
loc_5b123c:
cmp byte ptr [edi], 0
je short loc_5b124b
push ebx
push edi
call near ptr sub_5b0390
add esp, 8
loc_5b124b:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
inc esi
add edi, 020h
cmp esi, eax
jl short loc_5b1220
loc_5b1258:
mov eax, dword ptr ds:[unk_bc3ffc]
test eax, eax
mov dword ptr [esp + 010h], 0
jle near ptr loc_5b1375
mov esi, offset unk_bc1dc4
loc_5b1272:
fld dword ptr [esi + 4]
mov edx, dword ptr [esi - 4]
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 020h], edx
fstp dword ptr [esp + 028h]
fld dword ptr [esi + 0Ch]
lea edx, [esp + 014h]
mov dword ptr [esp + 024h], eax
push edx
mov dword ptr [esp + 018h], ecx
lea eax, [esp + 024h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 010h]
push eax
lea ecx, [esp + 034h]
push ecx
fstp dword ptr [esp + 028h]
mov ecx, offset g_fx
xor edi, edi
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
mov eax, dword ptr [esi - 028h]
test eax, eax
jle near ptr loc_5b1342
mov edx, dword ptr ds:[_ZN12CCutsceneMgr18ms_numCutsceneObjsE]
inc edx
cmp eax, edx
jge short loc_5b1342
mov eax, dword ptr [eax*4 + unk_bc3f14]
mov ebp, dword ptr [eax + 018h]
push ebp
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_5b1326
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_5b1326
lea edx, [esi - 024h]
push edx
call near ptr atoi
push ebp
mov ebx, eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov edi, eax
push ebx
push edi
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push edi
mov ebp, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edi, eax
shl ebp, 6
add esp, 014h
add edi, ebp
jmp short loc_5b1342
loc_5b1326:
lea eax, [esi - 024h]
push eax
push ebp
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
add esp, 8
test eax, eax
je short loc_5b1342
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
mov edi, eax
loc_5b1342:
push 1
push edi
lea ecx, [esp + 034h]
push ecx
lea edx, [esi - 054h]
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP11RwMatrixTagS2_h
mov ecx, dword ptr ds:[unk_bc3ffc]
mov dword ptr [esi - 034h], eax
mov eax, dword ptr [esp + 010h]
inc eax
add esi, 06Ch
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5b1272
loc_5b1375:
mov eax, dword ptr ds:[unk_bc2a30]
xor ebp, ebp
test eax, eax
jle short loc_5b13da
mov esi, offset unk_bc2a68
jmp short loc_5b1390
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_5b1390:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi]
mov edi, dword ptr [ecx*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov edx, dword ptr [esi + 4]
mov ebx, dword ptr [edx*4 + _ZN12CCutsceneMgr19ms_pCutsceneObjectsE]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edi + 018h]
push eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [esp + 014h]
push ecx
push eax
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
add esp, 0Ch
mov dword ptr [ebx + 0180h], edi
mov dword ptr [ebx + 017Ch], eax
mov eax, dword ptr ds:[unk_bc2a30]
inc ebp
add esi, 0Ch
cmp ebp, eax
jl short loc_5b1390
loc_5b13da:
pop edi
pop esi
pop ebp
loc_5b13dd:
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

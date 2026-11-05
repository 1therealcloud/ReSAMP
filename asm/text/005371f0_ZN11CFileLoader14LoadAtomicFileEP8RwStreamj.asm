.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CFileLoader21SetRelatedModelInfoCBEP8RpAtomicPv:near
extern _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv:near
extern _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv:near
extern unk_b71840:byte
public _ZN11CFileLoader14LoadAtomicFileEP8RwStreamj
public loc_537219
public loc_53725a
public loc_53726a
public loc_537271
public loc_53727a
.text segment byte public use32 'CODE'
_ZN11CFileLoader14LoadAtomicFileEP8RwStreamj:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx]
push esi
push edi
call dword ptr [eax + 4]
mov edi, eax
xor bl, bl
test edi, edi
je short loc_537219
test byte ptr [edi + 013h], 080h
je short loc_537219
mov bl, 1
call near ptr _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv
loc_537219:
mov esi, dword ptr [esp + 014h]
push 0
push 0
push 010h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_53725a
push esi
call near ptr _Z17RpClumpStreamReadP8RwStream
mov esi, eax
add esp, 4
test esi, esi
je short loc_537271
push esi
push offset _ZN11CFileLoader21SetRelatedModelInfoCBEP8RpAtomicPv
push esi
mov dword ptr ds:[unk_b71840], ebp
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 010h
loc_53725a:
mov eax, dword ptr [edi + 01Ch]
test eax, eax
je short loc_53727a
test bl, bl
je short loc_53726a
call near ptr _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
loc_53726a:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_537271:
test bl, bl
je short loc_53727a
call near ptr _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
loc_53727a:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

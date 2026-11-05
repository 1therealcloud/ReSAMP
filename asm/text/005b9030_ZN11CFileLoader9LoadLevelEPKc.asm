.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13LoadingScreenPKcS0_S0_:near
extern _Z20MatchAllModelStringsv:near
extern _Z21RwTexDictionaryCreatev:near
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _Z24LoadingScreenLoadingFilePKc:near
extern _Z25RwTexDictionaryGetCurrentv:near
extern _Z25RwTexDictionarySetCurrentP15RwTexDictionary:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming14AddImageToListEPKcb:near
extern _ZN10CStreaming5Init2Ev:near
extern _ZN11CFileLoader13LoadClumpFileEPKc:near
extern _ZN11CFileLoader14LoadAtomicFileEPKc:near
extern _ZN11CFileLoader15LoadObjectTypesEPKc:near
extern _ZN11CFileLoader17LoadCollisionFileEPKch:near
extern _ZN11CFileLoader17LoadTexDictionaryEPKc:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN11CFileLoader9LoadSceneEPKc:near
extern _ZN11CObjectData10InitialiseEPc:near
extern _ZN14CLoadingScreen14NewChunkLoadedEv:near
extern _ZN17CVehicleModelInfo15SetupCommonDataEv:near
extern _ZN6CTrain10InitTrainsEv:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CColStore18RemoveAllCollisionEv:near
extern _ZN9CColStore20LoadAllBoundingBoxesEv:near
extern _ZN9CColStore24BoundingBoxesPostProcessEv:near
extern _ZN9CIplStore20LoadAllRemainingIplsEv:near
extern _strrchr:near
extern aColfile:byte
extern aCollision:byte
extern aDataObject_dat:byte
extern aExit:byte
extern aHierfile:byte
extern aIde:byte
extern aImg:byte
extern aIpl:byte
extern aLoadingS:byte
extern aLoadingTheGame:byte
extern aModelfile:byte
extern aModelsGta_int_:byte
extern aObjectData:byte
extern aR:byte
extern aSetupVehicleIn:byte
extern aSplash:byte
extern aStreamingInit:byte
extern aTexdiction:byte
extern gString:byte
extern sprintf:near
extern strncmp:near
extern sub_5b38f0:near
extern unk_aae948:byte
public _ZN11CFileLoader9LoadLevelEPKc
public loc_5b9054
public loc_5b9080
public loc_5b90c0
public loc_5b90e0
public loc_5b90e4
public loc_5b912b
public loc_5b9168
public loc_5b9192
public loc_5b91bd
public loc_5b91e8
public loc_5b9213
public loc_5b9234
public loc_5b9240
public loc_5b92a0
public loc_5b92ab
public loc_5b92b8
public loc_5b92d1
public loc_5b92de
public loc_5b92e1
public loc_5b92f8
public loc_5b9326
.text segment byte public use32 'CODE'
_ZN11CFileLoader9LoadLevelEPKc:
sub esp, 044h
push ebx
push ebp
push esi
push edi
call near ptr _Z25RwTexDictionaryGetCurrentv
mov ebp, eax
xor bl, bl
test ebp, ebp
jne short loc_5b9054
call near ptr _Z21RwTexDictionaryCreatev
mov ebp, eax
push ebp
call near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
add esp, 4
loc_5b9054:
mov eax, dword ptr [esp + 058h]
push offset aR
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
push edi
mov dword ptr [esp + 01Ch], edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 0Ch
test esi, esi
je near ptr loc_5b92f8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b9080:
cmp byte ptr [esi], 023h
je near ptr loc_5b92e1
push 4
push esi
push offset aExit
call near ptr strncmp
add esp, 0Ch
test eax, eax
je near ptr loc_5b92f8
push 0Ah
push esi
push offset aTexdiction
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b912b
lea eax, [esi + 0Bh]
lea edx, [esp + 014h]
sub edx, eax
mov edi, edi
loc_5b90c0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b90c0
lea ecx, [esp + 014h]
push 05Ch
push ecx
call near ptr _strrchr
add esp, 8
test eax, eax
je short loc_5b90e0
inc eax
jmp short loc_5b90e4
loc_5b90e0:
lea eax, [esp + 014h]
loc_5b90e4:
push eax
push offset aLoadingS
push offset gString
call near ptr sprintf
push 0
push offset gString
push offset aLoadingTheGame
call near ptr _Z13LoadingScreenPKcS0_S0_
lea edx, [esp + 02Ch]
push edx
call near ptr _ZN11CFileLoader17LoadTexDictionaryEPKc
push ebp
mov esi, eax
push offset sub_5b38f0
push esi
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
push esi
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
add esp, 02Ch
jmp near ptr loc_5b92e1
loc_5b912b:
push 3
push esi
push offset aImg
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b9168
lea eax, [esi + 4]
mov edi, offset aModelsGta_int_
mov esi, eax
mov ecx, 013h
xor edx, edx
repe cmpsb
je near ptr loc_5b92e1
push 1
push eax
call near ptr _ZN10CStreaming14AddImageToListEPKcb
add esp, 8
jmp near ptr loc_5b92e1
loc_5b9168:
push 7
push esi
push offset aColfile
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b9192
add esi, 0Ah
push esi
call near ptr _Z24LoadingScreenLoadingFilePKc
push 0
push esi
call near ptr _ZN11CFileLoader17LoadCollisionFileEPKch
jmp near ptr loc_5b92de
loc_5b9192:
push 9
push esi
push offset aModelfile
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b91bd
add esi, 0Ah
push esi
call near ptr _Z24LoadingScreenLoadingFilePKc
push esi
call near ptr _ZN11CFileLoader14LoadAtomicFileEPKc
add esp, 8
jmp near ptr loc_5b92e1
loc_5b91bd:
push 8
push esi
push offset aHierfile
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b91e8
add esi, 9
push esi
call near ptr _Z24LoadingScreenLoadingFilePKc
push esi
call near ptr _ZN11CFileLoader13LoadClumpFileEPKc
add esp, 8
jmp near ptr loc_5b92e1
loc_5b91e8:
push 3
push esi
push offset aIde
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_5b9213
add esi, 4
push esi
call near ptr _Z24LoadingScreenLoadingFilePKc
push esi
call near ptr _ZN11CFileLoader15LoadObjectTypesEPKc
add esp, 8
jmp near ptr loc_5b92e1
loc_5b9213:
push 3
push esi
push offset aIpl
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne near ptr loc_5b92d1
test bl, bl
jne short loc_5b9234
call near ptr _Z20MatchAllModelStringsv
loc_5b9234:
lea eax, [esi + 4]
lea edx, [esp + 014h]
sub edx, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b9240:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b9240
test bl, bl
jne short loc_5b92b8
push offset aObjectData
call near ptr _Z24LoadingScreenLoadingFilePKc
push 0
push offset aDataObject_dat
call near ptr _ZN11CObjectData10InitialiseEPc
push offset aSetupVehicleIn
call near ptr _Z24LoadingScreenLoadingFilePKc
call near ptr _ZN17CVehicleModelInfo15SetupCommonDataEv
push offset aStreamingInit
call near ptr _Z24LoadingScreenLoadingFilePKc
call near ptr _ZN10CStreaming5Init2Ev
call near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
push offset aCollision
call near ptr _Z24LoadingScreenLoadingFilePKc
add esp, 018h
call near ptr _ZN9CColStore20LoadAllBoundingBoxesEv
mov esi, offset _ZN10CModelInfo16ms_modelInfoPtrsE
mov edi, edi
loc_5b92a0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5b92ab
mov eax, dword ptr [ecx]
call dword ptr [eax + 034h]
loc_5b92ab:
add esi, 4
cmp esi, offset unk_aae948
jl short loc_5b92a0
mov bl, 1
loc_5b92b8:
lea ecx, [esp + 014h]
push ecx
call near ptr _Z24LoadingScreenLoadingFilePKc
lea edx, [esp + 018h]
push edx
call near ptr _ZN11CFileLoader9LoadSceneEPKc
add esp, 8
jmp short loc_5b92e1
loc_5b92d1:
push 6
push esi
push offset aSplash
call near ptr strncmp
loc_5b92de:
add esp, 0Ch
loc_5b92e1:
mov edi, dword ptr [esp + 010h]
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
mov esi, eax
add esp, 4
test esi, esi
jne near ptr loc_5b9080
loc_5b92f8:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
push ebp
call near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
add esp, 8
pop edi
pop esi
pop ebp
test bl, bl
pop ebx
je short loc_5b9326
call near ptr _ZN9CIplStore20LoadAllRemainingIplsEv
call near ptr _ZN9CColStore24BoundingBoxesPostProcessEv
call near ptr _ZN6CTrain10InitTrainsEv
add esp, 044h
jmp near ptr _ZN9CColStore18RemoveAllCollisionEv
loc_5b9326:
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

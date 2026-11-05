.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern TheCamera:byte
extern _?CS_Text_Onscreentime:byte
extern _?StoreUncompressTxdName:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13FindPlayerPedi:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z24FindCutsceneAudioTrackIdPKc:near
extern _ZN10CDirectory8FindItemEPKcRjS2_:near
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed17ResetSprintEnergyEv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19RequestSpecialModelEiPKci:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN10CTimeCycle13m_ExtraColourE:byte
extern _ZN10CTimeCycle15StopExtraColourEb:near
extern _ZN10CTimeCycle16StartExtraColourEib:near
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN11CPlayerInfo14MakePlayerSafeEbf:near
extern _ZN11CPopulation20PedDensityMultiplierE:byte
extern _ZN12CAudioEngine20PreloadCutsceneTrackEsh:near
extern _ZN12CCutsceneMgr15ms_cutsceneNameE:byte
extern _ZN12CCutsceneMgr15ms_pCutsceneDirE:byte
extern _ZN12CCutsceneMgr16ms_numTextOutputE:byte
extern _ZN12CCutsceneMgr17m_PrevExtraColourE:byte
extern _ZN12CCutsceneMgr17m_fPrevCarDensityE:byte
extern _ZN12CCutsceneMgr17m_fPrevPedDensityE:byte
extern _ZN12CCutsceneMgr17ms_currTextOutputE:byte
extern _ZN12CCutsceneMgr17ms_cutsceneOffsetE:byte
extern _ZN12CCutsceneMgr19m_PrevExtraColourOnE:byte
extern _ZN12CCutsceneMgr21ms_cutsceneLoadStatusE:byte
extern _ZN12CCutsceneMgr21ms_numLoadObjectNamesE:byte
extern _ZN12CCutsceneMgr25LoadCutsceneData_postloadEv:near
extern _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE:byte
extern _ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE:byte
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera17SetNearClipScriptEf:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN7CWanted13ClearQdCrimesEv:near
extern _ZN8CCarCtrl20CarDensityMultiplierE:byte
extern _ZN8CRubbish13SetVisibilityEb:near
extern _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector:near
extern _ZdaPv:near
extern _Znaj:near
extern _atof:near
extern _eh_handler_5b05a0:near
extern _strtok:near
extern aAttach:byte
extern aCsplay:byte
extern aD:byte
extern aDDD:byte
extern aDDS:byte
extern aEnd_0:byte
extern aExtracol:byte
extern aFFF:byte
extern aFFFS:byte
extern aFinale:byte
extern aInfo:byte
extern aModel:byte
extern aOffset:byte
extern aPeffect:byte
extern aRemove:byte
extern aS_cut:byte
extern aText:byte
extern aUncompress:byte
extern atoi:near
extern data:byte
extern gString:byte
extern sprintf:near
extern sscanf:near
extern strcasecmp:near
extern strncmp:near
extern strncpy:near
extern sub_836c58:near
extern unk_8689c4:byte
extern unk_8689ec:byte
extern unk_868a4c:byte
extern unk_8e6440:byte
extern unk_8e65bc:byte
extern unk_b5ebc8:byte
extern unk_b5f208:byte
extern unk_b5f858:byte
extern unk_bc1cf8:byte
extern unk_bc1d70:byte
extern unk_bc1d90:byte
extern unk_bc1d94:byte
extern unk_bc1d98:byte
extern unk_bc1d9c:byte
extern unk_bc1da0:byte
extern unk_bc1dc0:byte
extern unk_bc1dc4:byte
extern unk_bc1dc8:byte
extern unk_bc1dcc:byte
extern unk_bc1dd0:byte
extern unk_bc1dd4:byte
extern unk_bc1dd8:byte
extern unk_bc1dd9:byte
extern unk_bc20d0:byte
extern unk_bc20d4:byte
extern unk_bc20d8:byte
extern unk_bc20dc:byte
extern unk_bc2a30:byte
extern unk_bc2a34:byte
extern unk_bc2a68:byte
extern unk_bc2a6c:byte
extern unk_bc2a70:byte
extern unk_bc2ec0:byte
extern unk_bc2fc0:byte
extern unk_bc31bc:byte
extern unk_bc31c0:byte
extern unk_bc3288:byte
extern unk_bc38c8:byte
extern unk_bc3ff8:byte
extern unk_bc3ffc:byte
extern unk_bc4038:byte
extern unk_bc403c:byte
public _ZN12CCutsceneMgr24LoadCutsceneData_preloadEv
public loc_5b0601
public loc_5b0610
public loc_5b062b
public loc_5b0642
public loc_5b06f0
public loc_5b074d
public loc_5b074f
public loc_5b0819
public def_5B0890
public loc_5b0830
public loc_5b083a
public loc_5b083d
public loc_5b0850
public loc_5b0863
public loc_5b0887
public loc_5b0897
public loc_5b08b6
public loc_5b08d5
public loc_5b08f4
public loc_5b0913
public loc_5b0932
public loc_5b0951
public loc_5b0970
public loc_5b0998
public loc_5b09e4
public loc_5b0a8d
public loc_5b0b04
public loc_5b0b40
public loc_5b0b80
public loc_5b0b93
public loc_5b0bd0
public loc_5b0bf0
public loc_5b0c0f
public loc_5b0c21
public loc_5b0c46
public loc_5b0c73
public loc_5b0c84
public loc_5b0c98
public loc_5b0ca1
public loc_5b0cb1
public loc_5b0cd0
public loc_5b0cfc
public loc_5b0d1c
public loc_5b0d7f
public loc_5b0df3
public loc_5b0e08
public loc_5b0f70
public loc_5b0fd6
public loc_5b0feb
public loc_5b100a
public loc_5b1040
public loc_5b1050
public loc_5b1070
public loc_5b1083
public loc_5b108f
public loc_5b10aa
public loc_5b10c0
public loc_5b10de
public loc_5b1114
public loc_5b1142
public loc_5b1150
public loc_5b1163
public loc_5b1174
public jpt_5B0890
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr24LoadCutsceneData_preloadEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5b05a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0544h
push ebx
push ebp
push esi
push edi
push offset aFinale
xor ebx, ebx
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
mov dword ptr [esp + 034h], ebx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5b0601
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
call near ptr _Z24FindCutsceneAudioTrackIdPKc
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_5b0601
push 1
push eax
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine20PreloadCutsceneTrackEsh
loc_5b0601:
mov esi, 012Ch
mov edi, offset unk_8e6440
jmp short loc_5b0610
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b0610:
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [eax + 8], bx
jg short loc_5b0642
cmp byte ptr [edi], 1
jne short loc_5b062b
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_5b062b:
mov ebp, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push offset unk_868a4c
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov dword ptr [ebp + 4], eax
loc_5b0642:
add edi, 014h
inc esi
cmp edi, offset unk_8e65bc
jle short loc_5b0610
mov eax, dword ptr ds:[_ZN10CTimeCycle13m_ExtraColourE]
mov edx, dword ptr ds:[_ZN11CPopulation20PedDensityMultiplierE]
mov dword ptr ds:[_ZN12CCutsceneMgr17m_PrevExtraColourE], eax
cmp dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], ebx
mov eax, dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE]
setne cl
mov dword ptr ds:[_ZN12CCutsceneMgr17m_fPrevCarDensityE], eax
mov dword ptr [esp + 024h], 0
mov eax, dword ptr [esp + 024h]
mov byte ptr ds:[_ZN12CCutsceneMgr19m_PrevExtraColourOnE], cl
mov dword ptr ds:[_ZN12CCutsceneMgr17m_fPrevPedDensityE], edx
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr ds:[unk_bc403c], eax
mov dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE], ecx
mov dword ptr ds:[unk_bc4038], edx
mov dword ptr ds:[_ZN12CCutsceneMgr16ms_numTextOutputE], ebx
mov dword ptr ds:[_ZN12CCutsceneMgr17ms_currTextOutputE], ebx
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE], ebx
mov dword ptr ds:[_ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE], ebx
mov dword ptr ds:[unk_bc2a30], ebx
mov dword ptr ds:[unk_bc3ff8], ebx
mov dword ptr ds:[unk_bc3ffc], ebx
mov byte ptr ds:[unk_bc1cf8], 0
mov eax, offset _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE
jmp short loc_5b06f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b06f0:
mov byte ptr [eax], 0
add eax, 020h
cmp eax, offset _?CS_Text_Onscreentime
jl short loc_5b06f0
xor eax, eax
mov ecx, 032h
mov edi, offset unk_bc31c0
rep stosd
push 03DCCCCCDh
mov ecx, offset TheCamera
call near ptr _ZN7CCamera17SetNearClipScriptEf
push ebx
call near ptr _ZN8CRubbish13SetVisibilityEb
push -1
call near ptr _Z13FindPlayerPedi
movzx edi, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edi, edi, 0190h
mov esi, eax
mov eax, dword ptr [esi + 0480h]
add esp, 8
add edi, offset _ZN6CWorld7PlayersE
cmp eax, ebx
je short loc_5b074d
mov ecx, dword ptr [eax]
jmp short loc_5b074f
loc_5b074d:
xor ecx, ecx
loc_5b074f:
call near ptr _ZN7CWanted13ClearQdCrimesEv
mov ebp, dword ptr [esi + 01Ch]
and ebp, 0FFFFFF7Fh
mov ecx, esi
mov dword ptr [esi + 01Ch], ebp
call near ptr _ZN10CPlayerPed17ResetSprintEnergyEv
push ebx
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 080h
add esp, 4
push 0461C4000h
push 1
mov ecx, edi
call near ptr _ZN11CPlayerInfo14MakePlayerSafeEbf
push offset _ZN12CCutsceneMgr15ms_cutsceneNameE
push offset aS_cut
push offset gString
call near ptr sprintf
add esp, 0Ch
lea ecx, [esp + 028h]
push ecx
mov ecx, dword ptr ds:[_ZN12CCutsceneMgr15ms_pCutsceneDirE]
lea edx, [esp + 01Ch]
push edx
push offset gString
call near ptr _ZN10CDirectory8FindItemEPKcRjS2_
test al, al
db 0Fh,084h,0D1h,08h,00h,00h ; je 0x5b108f
mov eax, dword ptr [esp + 018h]
shl eax, 0Bh
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 028h]
shl eax, 0Bh
push eax
mov dword ptr [esp + 02Ch], eax
call near ptr _Znaj
push offset data
mov edi, eax
push 1
push 2
mov dword ptr [esp + 07Ch], edi
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov ecx, dword ptr [esp + 028h]
mov esi, eax
push ecx
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
mov edx, dword ptr [esp + 040h]
push edx
push edi
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
push ebx
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 02Ch
mov dword ptr [esp + 034h], edi
mov dword ptr [esp + 014h], ebx
loc_5b0819:
mov byte ptr [esp + 013h], 0
mov edi, edi
def_5B0890:
mov ecx, dword ptr [esp + 034h]
lea edx, [esp + 0150h]
jmp short loc_5b0830
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b0830:
mov al, byte ptr [ecx]
cmp al, 0Ah
je short loc_5b083a
cmp al, 0Dh
jne short loc_5b083d
loc_5b083a:
inc ecx
jmp short loc_5b0830
loc_5b083d:
mov al, byte ptr [ecx]
test al, al
db 0Fh,084h,0A4h,07h,00h,00h ; je 0x5b0feb
cmp al, 0Ah
je short loc_5b0863
jmp short loc_5b0850
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b0850:
cmp al, 0Dh
je short loc_5b0863
test al, al
je short loc_5b0863
mov byte ptr [edx], al
mov al, byte ptr [ecx + 1]
inc edx
inc ecx
cmp al, 0Ah
jne short loc_5b0850
loc_5b0863:
mov dword ptr [esp + 034h], ecx
mov edi, offset aEnd_0
lea esi, [esp + 0150h]
mov ecx, 4
xor eax, eax
mov byte ptr [edx], 0
repe cmpsb
jne short loc_5b0887
mov dword ptr [esp + 014h], eax
jmp short def_5B0890
loc_5b0887:
mov eax, dword ptr [esp + 014h]
cmp eax, 8
ja short def_5B0890
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5b119c]
dd offset jpt_5B0890
loc_5b0897:
mov edi, offset aInfo
lea esi, [esp + 0150h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b08b6
mov dword ptr [esp + 014h], 1
loc_5b08b6:
mov edi, offset aModel
lea esi, [esp + 0150h]
mov ecx, 6
xor eax, eax
repe cmpsb
jne short loc_5b08d5
mov dword ptr [esp + 014h], 2
loc_5b08d5:
mov edi, offset aText
lea esi, [esp + 0150h]
mov ecx, 5
xor edx, edx
repe cmpsb
jne short loc_5b08f4
mov dword ptr [esp + 014h], 3
loc_5b08f4:
mov edi, offset aUncompress
lea esi, [esp + 0150h]
mov ecx, 0Bh
xor eax, eax
repe cmpsb
jne short loc_5b0913
mov dword ptr [esp + 014h], 4
loc_5b0913:
mov edi, offset aAttach
lea esi, [esp + 0150h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_5b0932
mov dword ptr [esp + 014h], 5
loc_5b0932:
mov edi, offset aRemove
lea esi, [esp + 0150h]
mov ecx, 7
xor eax, eax
repe cmpsb
jne short loc_5b0951
mov dword ptr [esp + 014h], 6
loc_5b0951:
mov edi, offset aPeffect
lea esi, [esp + 0150h]
mov ecx, 8
xor edx, edx
repe cmpsb
jne short loc_5b0970
mov dword ptr [esp + 014h], 7
loc_5b0970:
mov edi, offset aExtracol
lea esi, [esp + 0150h]
mov ecx, 9
xor eax, eax
repe cmpsb
db 0Fh,085h,095h,0FEh,0FFh,0FFh ; jne 0x5b0820
mov dword ptr [esp + 014h], 8
db 0E9h,088h,0FEh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0998:
mov al, byte ptr [esp + 013h]
test al, al
db 0Fh,085h,07Ch,0FEh,0FFh,0FFh ; jne 0x5b0820
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 0154h]
push offset aD
push edx
call near ptr sscanf
mov eax, dword ptr [esp + 03Ch]
add esp, 0Ch
test eax, eax
db 0Fh,084h,04Fh,0FEh,0FFh,0FFh ; je 0x5b0819
dec eax
push 0
push eax
mov dword ptr [esp + 038h], eax
call near ptr _ZN10CTimeCycle16StartExtraColourEib
add esp, 8
mov byte ptr [esp + 013h], 1
db 0E9h,03Ch,0FEh,0FFh,0FFh ; jmp 0x5b0820
loc_5b09e4:
push 6
lea eax, [esp + 0154h]
push offset aOffset
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
db 0Fh,085h,01Dh,0FEh,0FFh,0FFh ; jne 0x5b0820
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 0163h]
push offset aFFF
push ecx
call near ptr sscanf
push -1
call near ptr _Z13FindPlayerPedi
mov esi, eax
mov eax, dword ptr [esi + 046Ch]
add esp, 018h
test ah, 1
je short loc_5b0a8d
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_5b0a8d
push 1
push 0
push eax
lea ecx, [esp + 0A4h]
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
push esi
lea ecx, [esp + 09Ch]
mov dword ptr [esp + 0560h], 0
mov byte ptr [esp + 0ADh], 1
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
lea ecx, [esp + 098h]
mov dword ptr [esp + 055Ch], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
loc_5b0a8d:
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 040h]
push offset _ZN12CCutsceneMgr17ms_cutsceneOffsetE
mov dword ptr [esp + 05Ch], edx
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 064h], ecx
mov dword ptr ds:[_ZN12CCutsceneMgr17ms_cutsceneOffsetE], edx
mov dword ptr ds:[unk_bc4038], eax
mov dword ptr ds:[unk_bc403c], ecx
call near ptr _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector
push 0
call near ptr _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 090h], edx
lea edx, [esp + 090h]
push edx
mov dword ptr [esp + 098h], eax
mov dword ptr [esp + 09Ch], ecx
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
push 1
call near ptr _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb
add esp, 010h
db 0E9h,01Ch,0FDh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0b04:
lea eax, [esp + 0150h]
push offset unk_8689ec
push eax
call near ptr _strtok
lea ecx, [esp + 09Ch]
push ecx
push offset aD
push eax
call near ptr sscanf
push offset unk_8689ec
push 0
call near ptr _strtok
add esp, 01Ch
lea edx, [esp + 0110h]
nop
loc_5b0b40:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx], cl
inc edx
test cl, cl
jne short loc_5b0b40
push offset unk_8689ec
push 0
call near ptr _strtok
lea edx, [esp + 0118h]
push edx
mov esi, eax
call near ptr sub_836c58
add esp, 0Ch
test esi, esi
mov bl, 1
db 0Fh,084h,0AEh,0FCh,0FFh,0FFh ; je 0x5b0820
mov ebp, 2
jmp short loc_5b0b80
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5b0b80:
lea edx, [esp + 0B0h]
mov byte ptr [esp + 0B0h], 0
mov eax, esi
sub edx, esi
loc_5b0b93:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b0b93
lea eax, [esp + 0B0h]
push eax
call near ptr sub_836c58
mov edi, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
mov edx, edi
shl edx, 5
lea esi, [esp + 0114h]
mov ecx, edx
add esp, 4
sub ecx, esi
lea eax, [esp + 0110h]
lea esi, [ecx + unk_bc38c8]
loc_5b0bd0:
mov cl, byte ptr [eax]
mov byte ptr [esi + eax*1], cl
inc eax
test cl, cl
jne short loc_5b0bd0
lea ecx, [esp + 0B0h]
sub edx, ecx
lea eax, [esp + 0B0h]
lea edx, [edx + unk_bc3288]
loc_5b0bf0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b0bf0
test bl, bl
je short loc_5b0c0f
xor bl, bl
mov dword ptr [edi*4 + unk_bc31c0], ebp
mov byte ptr [edi + unk_bc2a34], bl
jmp short loc_5b0c21
loc_5b0c0f:
mov byte ptr [edi + unk_bc2a34], 1
mov dword ptr [edi*4 + unk_bc31c0], 3
loc_5b0c21:
push offset unk_8689ec
inc edi
push 0
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE], edi
call near ptr _strtok
mov esi, eax
add esp, 8
test esi, esi
jne near ptr loc_5b0b80
db 0E9h,0DAh,0FBh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0c46:
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 070h]
push ecx
lea edx, [esp + 015Ch]
push offset aDDS
push edx
call near ptr sscanf
lea eax, [esp + 030h]
add esp, 014h
xor bl, bl
lea edx, [eax + 1]
loc_5b0c73:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5b0c73
sub eax, edx
mov dword ptr [esp + 03Ch], eax
je short loc_5b0cb1
xor ecx, ecx
loc_5b0c84:
mov al, byte ptr [esp + ecx*1 + 01Ch]
cmp al, 061h
lea ecx, [esp + ecx*1 + 01Ch]
jb short loc_5b0c98
cmp al, 07Ah
ja short loc_5b0c98
sub al, 020h
mov byte ptr [ecx], al
loc_5b0c98:
lea eax, [esp + 01Ch]
inc bl
lea edx, [eax + 1]
loc_5b0ca1:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5b0ca1
movzx ecx, bl
sub eax, edx
cmp ecx, eax
jb short loc_5b0c84
loc_5b0cb1:
mov esi, dword ptr ds:[_ZN12CCutsceneMgr16ms_numTextOutputE]
lea ecx, [esi*8]
mov edx, ecx
lea ecx, [esp + 01Ch]
sub edx, ecx
lea eax, [esp + 01Ch]
lea edx, [edx + unk_bc2fc0]
loc_5b0cd0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5b0cd0
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 064h]
mov dword ptr [esi*4 + unk_bc2ec0], edx
mov dword ptr [esi*4 + _?CS_Text_Onscreentime], eax
inc esi
mov dword ptr ds:[_ZN12CCutsceneMgr16ms_numTextOutputE], esi
db 0E9h,024h,0FBh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0cfc:
lea ecx, [esp + 0150h]
push offset unk_8689ec
push ecx
call near ptr _strtok
push eax
call near ptr _?StoreUncompressTxdName
add esp, 0Ch
db 0E9h,04h,0FBh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0d1c:
lea edx, [esp + 074h]
push edx
lea eax, [esp + 088h]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 015Ch]
push offset aDDD
push edx
call near ptr sscanf
mov ecx, dword ptr ds:[unk_bc2a30]
mov edx, dword ptr [esp + 060h]
lea eax, [ecx + ecx*2]
shl eax, 2
mov dword ptr [eax + unk_bc2a68], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + unk_bc2a6c], edx
mov edx, dword ptr [esp + 088h]
add esp, 014h
inc ecx
mov dword ptr [eax + unk_bc2a70], edx
mov dword ptr ds:[unk_bc2a30], ecx
db 0E9h,0A1h,0FAh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0d7f:
lea eax, [esp + 0130h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 088h]
push eax
lea ecx, [esp + 0160h]
push offset aFFFS
push ecx
call near ptr sscanf
mov eax, dword ptr ds:[unk_bc3ff8]
mov edx, dword ptr [esp + 094h]
imul eax, eax, 02Ch
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [eax + unk_bc20d0], edx
mov edx, dword ptr [esp + 098h]
mov dword ptr [eax + unk_bc20d4], ecx
mov dword ptr [eax + unk_bc20d8], edx
lea edx, [esp + 0148h]
add esp, 018h
sub eax, edx
lea ecx, [esp + 0130h]
lea edx, [eax + unk_bc20dc]
loc_5b0df3:
mov al, byte ptr [ecx]
mov byte ptr [edx + ecx*1], al
inc ecx
test al, al
jne short loc_5b0df3
inc dword ptr ds:[unk_bc3ff8]
db 0E9h,018h,0FAh,0FFh,0FFh ; jmp 0x5b0820
loc_5b0e08:
xor eax, eax
mov ecx, 8
lea edi, [esp + 0F0h]
rep stosd
mov ecx, 8
lea edi, [esp + 0D0h]
rep stosd
lea eax, [esp + 0150h]
push offset unk_8689c4
push eax
call near ptr _strtok
push 01Fh
push eax
lea ecx, [esp + 0100h]
push ecx
call near ptr strncpy
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr atoi
push offset unk_8689c4
push 0
mov esi, eax
call near ptr _strtok
push eax
call near ptr atoi
push offset unk_8689c4
push 0
mov edi, eax
call near ptr _strtok
push eax
call near ptr atoi
push offset unk_8689c4
push 0
mov ebp, eax
call near ptr _strtok
add esp, 040h
push 01Fh
push eax
lea edx, [esp + 0D8h]
push edx
call near ptr strncpy
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr _atof
fstp dword ptr [esp + 060h]
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr _atof
fstp dword ptr [esp + 09Ch]
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr _atof
fstp dword ptr [esp + 0A0h]
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr _atof
fstp dword ptr [esp + 08Ch]
push offset unk_8689c4
push 0
call near ptr _strtok
add esp, 044h
push eax
call near ptr _atof
fstp dword ptr [esp + 040h]
push offset unk_8689c4
push 0
call near ptr _strtok
push eax
call near ptr _atof
mov eax, dword ptr ds:[unk_bc3ffc]
add esp, 010h
imul eax, eax, 06Ch
mov dword ptr [eax + unk_bc1d90], 0
mov dword ptr [eax + unk_bc1d94], esi
lea esi, [esp + 0D0h]
mov edx, eax
sub edx, esi
mov dword ptr [eax + unk_bc1d98], edi
mov dword ptr [eax + unk_bc1d9c], ebp
lea ecx, [esp + 0D0h]
lea esi, [edx + unk_bc1da0]
mov edi, edi
loc_5b0f70:
mov dl, byte ptr [ecx]
mov byte ptr [ecx + esi*1], dl
inc ecx
test dl, dl
jne short loc_5b0f70
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [eax + unk_bc1dc0], ecx
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + unk_bc1dc4], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [eax + unk_bc1dc8], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + unk_bc1dcc], edx
mov dword ptr [eax + unk_bc1dd0], ecx
fstp dword ptr [eax + unk_bc1dd4]
mov byte ptr [eax + unk_bc1dd8], 0
lea edx, [esp + 0F0h]
mov byte ptr [eax + unk_bc1dd9], 0
sub eax, edx
lea ecx, [esp + 0F0h]
lea edx, [eax + unk_bc1d70]
loc_5b0fd6:
mov al, byte ptr [ecx]
mov byte ptr [ecx + edx*1], al
inc ecx
test al, al
jne short loc_5b0fd6
inc dword ptr ds:[unk_bc3ffc]
db 0E9h,035h,0F8h,0FFh,0FFh ; jmp 0x5b0820
loc_5b0feb:
mov eax, dword ptr [esp + 06Ch]
push eax
call near ptr _ZdaPv
mov al, byte ptr [esp + 017h]
add esp, 4
test al, al
jne short loc_5b100a
push 0
call near ptr _ZN10CTimeCycle15StopExtraColourEb
add esp, 4
loc_5b100a:
mov eax, dword ptr ds:[unk_b5f858]
test eax, eax
mov ebx, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
jle short loc_5b1083
mov ebp, eax
lea edi, [ebx*4 + unk_bc31c0]
mov ecx, ebp
mov eax, 2
mov edx, ebx
rep stosd
shl edx, 5
xor edi, edi
add ebx, ebp
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE], ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b1040:
lea eax, [edi + unk_b5f208]
mov ecx, edx
sub ecx, eax
lea esi, [ecx + unk_bc38c8]
loc_5b1050:
mov cl, byte ptr [eax]
mov byte ptr [eax + esi*1], cl
inc eax
test cl, cl
jne short loc_5b1050
lea eax, [edi + unk_b5ebc8]
mov ecx, edx
sub ecx, eax
lea esi, [ecx + unk_bc3288]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b1070:
mov cl, byte ptr [eax]
mov byte ptr [eax + esi*1], cl
inc eax
test cl, cl
jne short loc_5b1070
add edx, 020h
add edi, 020h
dec ebp
jne short loc_5b1040
loc_5b1083:
xor edi, edi
cmp ebx, edi
mov dword ptr ds:[unk_b5f858], edi
jne short loc_5b10aa
loc_5b108f:
call near ptr _ZN12CCutsceneMgr25LoadCutsceneData_postloadEv
mov ecx, dword ptr [esp + 0554h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_5b10aa:
mov ebp, 1
jle near ptr loc_5b1174
mov ebx, dword ptr [esp + 02Ch]
mov esi, offset unk_bc38c8
mov edi, edi
loc_5b10c0:
push offset aCsplay
push esi
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5b10de
mov dword ptr [edi*4 + unk_bc31c0], ebp
jmp near ptr loc_5b1163
loc_5b10de:
mov eax, dword ptr [edi*4 + unk_bc31c0]
cmp eax, 2
jne short loc_5b1150
lea edx, [esp + 02Ch]
push edx
push esi
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
push 01Ch
je short loc_5b1114
mov eax, dword ptr [esp + 030h]
push eax
mov dword ptr [edi*4 + unk_bc31c0], eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_5b1163
loc_5b1114:
lea eax, [ebx + 012Ch]
push esi
push eax
mov dword ptr [edi*4 + unk_bc31c0], eax
call near ptr _ZN10CStreaming19RequestSpecialModelEiPKci
add esp, 0Ch
inc ebx
lea eax, [ebx + ebx*4]
mov cl, byte ptr [eax*4 + unk_8e6440]
cmp cl, 1
lea eax, [eax*4 + unk_8e6440]
jne short loc_5b1163
loc_5b1142:
mov cl, byte ptr [eax + 014h]
add eax, 014h
inc ebx
cmp cl, 1
je short loc_5b1142
jmp short loc_5b1163
loc_5b1150:
cmp eax, 3
jne short loc_5b1163
mov eax, dword ptr [edi*4 + unk_bc31bc]
mov dword ptr [edi*4 + unk_bc31c0], eax
loc_5b1163:
mov eax, dword ptr ds:[_ZN12CCutsceneMgr21ms_numLoadObjectNamesE]
inc edi
add esi, 020h
cmp edi, eax
jl near ptr loc_5b10c0
loc_5b1174:
push ebp
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov ecx, dword ptr [esp + 0558h]
add esp, 4
pop edi
mov dword ptr ds:[_ZN12CCutsceneMgr21ms_cutsceneLoadStatusE], ebp
mov dword ptr fs:[0], ecx
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_5B0890:
dd offset loc_5b0897
dd offset loc_5b09e4
dd offset loc_5b0b04
dd offset loc_5b0c46
dd offset loc_5b0cfc
dd offset loc_5b0d1c
dd offset loc_5b0d7f
dd offset loc_5b0e08
dd offset loc_5b0998
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSpecialFX8bLiftCamE:byte
extern _ZN10CSpecialFX9bVideoCamE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CMonsterTruckC2Eih:near
extern _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef:near
extern _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix:near
extern _ZN4CBmxC2Eih:near
extern _ZN5CBikeC2Eih:near
extern _ZN5CBoatC2Eih:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CHeliC2Eih:near
extern _ZN6CClock12SetGameClockEhhh:near
extern _ZN6CPlaneC2Eih:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTrainC2Eih:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixpLERKS_:near
extern _ZN7CReplay14FinishPlaybackEv:near
extern _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer:near
extern _ZN7CReplay19m_PedPoolConversionE:byte
extern _ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes:near
extern _ZN7CReplay23m_VehiclePoolConversionE:byte
extern _ZN7CReplay7BuffersE:byte
extern _ZN8CTrailerC2Eih:near
extern _ZN8CVehiclenwEji:near
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZN9CQuadBikeC2Eih:near
extern _eh_handler_45f380:near
extern fOne:byte
extern sub_45bff0:near
extern sub_45c0d0:near
extern sub_45cdb0:near
extern sub_45d060:near
extern sub_721d50:near
extern unk_8e4cd0:byte
extern unk_97f66d:byte
extern unk_97f670:byte
extern unk_97f674:byte
extern unk_97f678:byte
extern unk_97fb7c:byte
extern unk_b6f084:byte
extern unk_b6f154:byte
extern unk_b6f97c:byte
extern unk_b6f99c:byte
extern unk_b6f9a0:byte
extern unk_b6f9a4:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
extern unk_b6f9bc:byte
extern unk_b6f9c0:byte
extern unk_b6f9c4:byte
extern unk_b6f9cc:byte
extern unk_b6f9d0:byte
extern unk_b6f9d4:byte
extern unk_c7c748:byte
extern unk_c7c74c:byte
extern unk_c7c750:byte
extern unk_c7c754:byte
extern unk_c7c758:byte
extern unk_c7c75c:byte
extern unk_c7c760:byte
public _ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj
public loc_45f3a9
public def_45F3CA
public loc_45f3d1
public loc_45f3ff
public loc_45f428
public loc_45f464
public loc_45f4a0
public loc_45f4de
public loc_45f513
public loc_45f548
public loc_45f57d
public loc_45f57f
public def_45F421
public loc_45f5d4
public loc_45f5df
public loc_45f5ea
public loc_45f5f0
public loc_45f620
public loc_45f628
public loc_45f635
public loc_45f63d
public loc_45f66d
public loc_45f6b9
public loc_45f6bb
public loc_45f712
public loc_45f71d
public loc_45f723
public loc_45f753
public loc_45f75d
public loc_45f773
public loc_45f77b
public loc_45f7ab
public loc_45f7f7
public loc_45f7f9
public loc_45f850
public loc_45f85b
public loc_45f861
public loc_45f891
public loc_45f899
public loc_45f8a6
public loc_45f8ae
public loc_45f8de
public loc_45f92a
public loc_45f92c
public loc_45f983
public loc_45f98e
public loc_45f994
public loc_45f9c4
public loc_45f9cc
public loc_45f9d9
public loc_45f9e1
public loc_45fa11
public loc_45fa5d
public loc_45fa5f
public loc_45fab6
public loc_45fac1
public loc_45fac7
public loc_45faf7
public loc_45fb01
public loc_45fb20
public loc_45fb28
public loc_45fb58
public loc_45fba4
public loc_45fba6
public loc_45fbfd
public loc_45fc08
public loc_45fc0e
public loc_45fc3e
public loc_45fc46
public loc_45fc53
public loc_45fc5b
public loc_45fc74
public loc_45fca4
public loc_45fcc2
public loc_45fcd5
public loc_45fd10
public loc_45fe32
public loc_45fe54
public loc_45fe7c
public loc_45fe89
public loc_45fe99
public loc_45ff0f
public loc_45ff4b
public loc_45ff88
public loc_45ff90
public loc_45ffbc
public loc_45ffdc
public loc_45ffe4
public loc_45ffee
public loc_45fff8
public loc_460012
public loc_460032
public loc_46004c
public jpt_45F3CA
public jpt_45F421
.text segment byte public use32 'CODE'
_ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_45f380
push eax
mov dword ptr fs:[0], esp
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
call near ptr sub_721d50
mov ebx, dword ptr [esp + 06Ch]
mov ebp, dword ptr [esp + 06Ch]
loc_45f3a9:
or edi, 0FFFFFFFFh
db 08Dh,064h,024h,00h ; lea esp, [esp]
def_45F3CA:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx]
lea esi, [ecx + eax*1]
mov al, byte ptr [esi]
cmp al, 8
db 0Fh,084h,08Ah,0Ch,00h,00h ; je 0x46004c
movzx eax, al
cmp eax, 013h
ja short def_45F3CA
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x46006c]
dd offset jpt_45F3CA
loc_45f3d1:
movzx ecx, byte ptr [esi + 1]
mov eax, dword ptr [ecx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45f3ff
mov edx, eax
imul edx, edx, 0A18h
add edx, dword ptr [ecx]
mov dword ptr [esp + 06Ch], edx
db 0Fh,085h,0F1h,01h,00h,00h ; jne 0x45f5f0
loc_45f3ff:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
db 0Fh,085h,0CBh,01h,00h,00h ; jne 0x45f5df
movzx ecx, byte ptr [esi + 030h]
cmp ecx, 0Bh
db 0Fh,087h,064h,01h,00h,00h ; ja 0x45f585
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4600bc]
dd offset jpt_45F421
loc_45f428:
shl eax, 8
push eax
push 06ACh
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 0
je near ptr loc_45f57d
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN6CTrainC2Eih
jmp near ptr loc_45f57f
loc_45f464:
shl eax, 8
push eax
push 07E8h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 1
je near ptr loc_45f57d
movsx edx, word ptr [esi + 01Ah]
push 2
push edx
mov ecx, eax
call near ptr _ZN5CBoatC2Eih
jmp near ptr loc_45f57f
loc_45f4a0:
shl eax, 8
push eax
push 0988h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 2
je near ptr loc_45f57d
movsx ecx, word ptr [esi + 01Ah]
push 1
push 2
push ecx
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
jmp near ptr loc_45f57f
loc_45f4de:
shl eax, 8
push eax
push 09F4h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 3
je short loc_45f57d
movsx edx, word ptr [esi + 01Ah]
push 2
push edx
mov ecx, eax
call near ptr _ZN8CTrailerC2Eih
jmp short loc_45f57f
loc_45f513:
shl eax, 8
push eax
push 09BCh
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 4
je short loc_45f57d
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN9CQuadBikeC2Eih
jmp short loc_45f57f
loc_45f548:
shl eax, 8
push eax
push 099Ch
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 5
je short loc_45f57d
movsx edx, word ptr [esi + 01Ah]
push 2
push edx
mov ecx, eax
call near ptr _ZN13CMonsterTruckC2Eih
jmp short loc_45f57f
loc_45f57d:
xor eax, eax
loc_45f57f:
mov dword ptr [esp + 064h], edi
mov ebp, eax
def_45F421:
mov al, byte ptr [ebp + 036h]
mov edi, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp + 014h]
and al, 7
or al, 8
mov byte ptr [ebp + 036h], al
mov al, byte ptr [ebp + 042Fh]
or al, 8
push ecx
and edi, 0FFFFFFFEh
lea ecx, [esi + 4]
mov byte ptr [ebp + 042Fh], al
mov dword ptr [ebp + 01Ch], edi
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov dl, byte ptr [esi + 02Dh]
mov byte ptr [ebp + 0434h], dl
mov al, byte ptr [esi + 02Eh]
mov byte ptr [ebp + 0435h], al
cmp dword ptr [ebp + 0594h], 5
jne short loc_45f5d4
and byte ptr [ebp + 05ACh], 0FBh
loc_45f5d4:
push ebp
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45f5ea
loc_45f5df:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45f5ea:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45f5f0:
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45f635
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45f635
test byte ptr [edx + eax*1], 080h
je short loc_45f620
xor eax, eax
jmp short loc_45f628
loc_45f620:
imul eax, eax, 0A18h
add eax, ecx
loc_45f628:
mov ecx, dword ptr [esp + 070h]
push ecx
push eax
mov ecx, esi
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
loc_45f635:
add dword ptr [ebx], 034h
db 0E9h,06Ch,0FDh,0FFh,0FFh ; jmp 0x45f3a9
loc_45f63d:
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45f66d
mov edi, dword ptr [ecx]
mov edx, eax
imul edx, edx, 0A18h
add edx, edi
mov dword ptr [esp + 06Ch], edx
jne near ptr loc_45f723
loc_45f66d:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne near ptr loc_45f712
shl eax, 8
push eax
push 0A18h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 6
je short loc_45f6b9
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
mov edi, eax
jmp short loc_45f6bb
loc_45f6b9:
xor edi, edi
loc_45f6bb:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [edi + 042Fh]
mov dl, byte ptr [edi + 036h]
and eax, 0FFFFFFFEh
or cl, 8
and dl, 7
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [edi + 014h]
or dl, 8
mov byte ptr [edi + 042Fh], cl
push eax
lea ecx, [esi + 4]
mov dword ptr [esp + 068h], 0FFFFFFFFh
mov ebp, edi
mov byte ptr [edi + 036h], dl
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [esi + 02Dh]
mov byte ptr [edi + 0434h], cl
mov dl, byte ptr [esi + 02Eh]
push edi
mov byte ptr [edi + 0435h], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45f71d
loc_45f712:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45f71d:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45f723:
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45f773
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45f773
test byte ptr [edx + eax*1], 080h
je short loc_45f753
xor edi, edi
jmp short loc_45f75d
loc_45f753:
imul eax, eax, 0A18h
add eax, ecx
mov edi, eax
loc_45f75d:
mov ecx, dword ptr [esp + 070h]
push ecx
push edi
mov ecx, esi
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
mov edx, dword ptr [esi + 034h]
mov dword ptr [edi + 084Ch], edx
loc_45f773:
add dword ptr [ebx], 038h
db 0E9h,02Eh,0FCh,0FFh,0FFh ; jmp 0x45f3a9
loc_45f77b:
movzx eax, byte ptr [esi + 1]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45f7ab
mov edi, dword ptr [ecx]
mov edx, eax
imul edx, edx, 0A18h
add edx, edi
mov dword ptr [esp + 06Ch], edx
jne near ptr loc_45f861
loc_45f7ab:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne near ptr loc_45f850
shl eax, 8
push eax
push 0814h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 7
je short loc_45f7f7
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN5CBikeC2Eih
mov edi, eax
jmp short loc_45f7f9
loc_45f7f7:
xor edi, edi
loc_45f7f9:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [edi + 042Fh]
mov dl, byte ptr [edi + 036h]
and eax, 0FFFFFFFEh
or cl, 8
and dl, 7
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [edi + 014h]
or dl, 8
mov byte ptr [edi + 042Fh], cl
push eax
lea ecx, [esi + 4]
mov dword ptr [esp + 068h], 0FFFFFFFFh
mov ebp, edi
mov byte ptr [edi + 036h], dl
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [esi + 02Dh]
mov byte ptr [edi + 0434h], cl
mov dl, byte ptr [esi + 02Eh]
push edi
mov byte ptr [edi + 0435h], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45f85b
loc_45f850:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45f85b:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45f861:
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45f8a6
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45f8a6
test byte ptr [edx + eax*1], 080h
je short loc_45f891
xor eax, eax
jmp short loc_45f899
loc_45f891:
imul eax, eax, 0A18h
add eax, ecx
loc_45f899:
mov ecx, dword ptr [esp + 070h]
push ecx
push eax
mov ecx, esi
call near ptr sub_45c0d0
loc_45f8a6:
add dword ptr [ebx], 038h
db 0E9h,0FBh,0FAh,0FFh,0FFh ; jmp 0x45f3a9
loc_45f8ae:
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45f8de
mov edi, dword ptr [ecx]
mov edx, eax
imul edx, edx, 0A18h
add edx, edi
mov dword ptr [esp + 06Ch], edx
jne near ptr loc_45f994
loc_45f8de:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne near ptr loc_45f983
shl eax, 8
push eax
push 0838h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 8
je short loc_45f92a
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN4CBmxC2Eih
mov edi, eax
jmp short loc_45f92c
loc_45f92a:
xor edi, edi
loc_45f92c:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [edi + 042Fh]
mov dl, byte ptr [edi + 036h]
and eax, 0FFFFFFFEh
or cl, 8
and dl, 7
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [edi + 014h]
or dl, 8
mov byte ptr [edi + 042Fh], cl
push eax
lea ecx, [esi + 4]
mov dword ptr [esp + 068h], 0FFFFFFFFh
mov ebp, edi
mov byte ptr [edi + 036h], dl
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [esi + 02Dh]
mov byte ptr [edi + 0434h], cl
mov dl, byte ptr [esi + 02Eh]
push edi
mov byte ptr [edi + 0435h], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45f98e
loc_45f983:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45f98e:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45f994:
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45f9d9
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45f9d9
test byte ptr [edx + eax*1], 080h
je short loc_45f9c4
xor eax, eax
jmp short loc_45f9cc
loc_45f9c4:
imul eax, eax, 0A18h
add eax, ecx
loc_45f9cc:
mov ecx, dword ptr [esp + 070h]
push ecx
push eax
mov ecx, esi
call near ptr sub_45bff0
loc_45f9d9:
add dword ptr [ebx], 038h
db 0E9h,0C8h,0F9h,0FFh,0FFh ; jmp 0x45f3a9
loc_45f9e1:
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45fa11
mov edi, dword ptr [ecx]
mov edx, eax
imul edx, edx, 0A18h
add edx, edi
mov dword ptr [esp + 06Ch], edx
jne near ptr loc_45fac7
loc_45fa11:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne near ptr loc_45fab6
shl eax, 8
push eax
push 0A04h
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 9
je short loc_45fa5d
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN6CPlaneC2Eih
mov edi, eax
jmp short loc_45fa5f
loc_45fa5d:
xor edi, edi
loc_45fa5f:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [edi + 042Fh]
mov dl, byte ptr [edi + 036h]
and eax, 0FFFFFFFEh
or cl, 8
and dl, 7
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [edi + 014h]
or dl, 8
mov byte ptr [edi + 042Fh], cl
push eax
lea ecx, [esi + 4]
mov dword ptr [esp + 068h], 0FFFFFFFFh
mov ebp, edi
mov byte ptr [edi + 036h], dl
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [esi + 02Dh]
mov byte ptr [edi + 0434h], cl
mov dl, byte ptr [esi + 02Eh]
push edi
mov byte ptr [edi + 0435h], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45fac1
loc_45fab6:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45fac1:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45fac7:
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45fb20
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45fb20
test byte ptr [edx + eax*1], 080h
je short loc_45faf7
xor edi, edi
jmp short loc_45fb01
loc_45faf7:
imul eax, eax, 0A18h
add eax, ecx
mov edi, eax
loc_45fb01:
mov ecx, dword ptr [esp + 070h]
push ecx
push edi
mov ecx, esi
call near ptr _ZN20CPacketVehicleUpdate7ExtractEP8CVehiclef
mov edx, dword ptr [esi + 038h]
mov dword ptr [edi + 09C8h], edx
mov eax, dword ptr [esi + 034h]
mov dword ptr [edi + 09C4h], eax
loc_45fb20:
add dword ptr [ebx], 03Ch
db 0E9h,081h,0F8h,0FFh,0FFh ; jmp 0x45f3a9
loc_45fb28:
movzx ecx, byte ptr [esi + 1]
mov eax, dword ptr [ecx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45fb58
mov edi, dword ptr [ecx]
mov edx, eax
imul edx, edx, 0A18h
add edx, edi
mov dword ptr [esp + 06Ch], edx
jne near ptr loc_45fc0e
loc_45fb58:
movsx ecx, word ptr [esi + 01Ah]
lea edx, [ecx + ecx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne near ptr loc_45fbfd
shl eax, 8
push eax
push 06ACh
mov dword ptr [esp + 074h], eax
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 064h], 0Ah
je short loc_45fba4
movsx ecx, word ptr [esi + 01Ah]
push 2
push ecx
mov ecx, eax
call near ptr _ZN6CTrainC2Eih
mov edi, eax
jmp short loc_45fba6
loc_45fba4:
xor edi, edi
loc_45fba6:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [edi + 042Fh]
mov dl, byte ptr [edi + 036h]
and eax, 0FFFFFFFEh
or cl, 8
and dl, 7
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [edi + 014h]
or dl, 8
mov byte ptr [edi + 042Fh], cl
push eax
lea ecx, [esi + 4]
mov dword ptr [esp + 068h], 0FFFFFFFFh
mov ebp, edi
mov byte ptr [edi + 036h], dl
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov cl, byte ptr [esi + 02Dh]
mov byte ptr [edi + 0434h], cl
mov dl, byte ptr [esi + 02Eh]
push edi
mov byte ptr [edi + 0435h], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
jmp short loc_45fc08
loc_45fbfd:
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45fc08:
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45fc0e:
movzx eax, byte ptr [esi + 1]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
mov edx, dword ptr [ecx + 4]
test byte ptr [edx + eax*1], 080h
jne short loc_45fc53
mov ecx, dword ptr [ecx]
mov edi, eax
imul edi, edi, 0A18h
add edi, ecx
mov dword ptr [esp + 06Ch], edi
je short loc_45fc53
test byte ptr [eax + edx*1], 080h
je short loc_45fc3e
xor eax, eax
jmp short loc_45fc46
loc_45fc3e:
imul eax, eax, 0A18h
add eax, ecx
loc_45fc46:
mov ecx, dword ptr [esp + 070h]
push ecx
push eax
mov ecx, esi
call near ptr sub_45cdb0
loc_45fc53:
add dword ptr [ebx], 04Ch
db 0E9h,04Eh,0F7h,0FFh,0FFh ; jmp 0x45f3a9
loc_45fc5b:
push 0
push 0
push esi
call near ptr _ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes
mov eax, dword ptr [ebx]
add esp, 0Ch
add eax, 8
mov dword ptr [ebx], eax
db 0E9h,03Ch,0F7h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fc74:
movzx edx, byte ptr [esi + 1]
mov eax, dword ptr [edx*4 + _ZN7CReplay19m_PedPoolConversionE]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_45fca4
mov ecx, dword ptr [esp + 070h]
push ebx
xor eax, eax
push ecx
push eax
call near ptr _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer
add esp, 0Ch
db 0E9h,0Ch,0F7h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fca4:
mov edx, dword ptr [ecx]
imul eax, eax, 07C4h
mov ecx, dword ptr [esp + 070h]
push ebx
add eax, edx
push ecx
push eax
call near ptr _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer
add esp, 0Ch
db 0E9h,0EEh,0F6h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fcc2:
fld dword ptr ds:[fOne]
mov eax, offset unk_b6f9a4
fsub dword ptr [esp + 070h]
fst dword ptr [esp + 06Ch]
loc_45fcd5:
fld st(0)
add eax, 010h
cmp eax, offset unk_b6f9d4
fmul dword ptr [eax - 018h]
fstp dword ptr [eax - 018h]
fld st(0)
fmul dword ptr [eax - 014h]
fstp dword ptr [eax - 014h]
fld st(0)
fmul dword ptr [eax - 010h]
fstp dword ptr [eax - 010h]
jle short loc_45fcd5
lea edx, [esi + 4]
fstp st(0)
push edx
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrixC2ERKS_
mov dword ptr [esp + 064h], 0Bh
xor eax, eax
loc_45fd10:
fld dword ptr [esp + 070h]
add eax, 4
cmp eax, 0Ch
fmul dword ptr [esp + eax*4 + 4]
fstp dword ptr [esp + eax*4 + 4]
fld dword ptr [esp + 070h]
fmul dword ptr [esp + eax*4 + 8]
fstp dword ptr [esp + eax*4 + 8]
fld dword ptr [esp + 070h]
fmul dword ptr [esp + eax*4 + 0Ch]
fstp dword ptr [esp + eax*4 + 0Ch]
jle short loc_45fd10
lea eax, [esp + 014h]
push eax
mov ecx, offset unk_b6f99c
call near ptr _ZN7CMatrixpLERKS_
fld dword ptr [esp + 070h]
mov ecx, dword ptr ds:[unk_b6f97c]
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr ds:[unk_b6f9cc]
mov dword ptr [eax + 040h], edx
mov ecx, dword ptr ds:[unk_b6f9d0]
mov dword ptr [eax + 044h], ecx
mov edx, dword ptr ds:[unk_b6f9d4]
mov dword ptr [eax + 048h], edx
mov ecx, dword ptr ds:[unk_b6f9ac]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr ds:[unk_b6f9b0]
mov dword ptr [eax + 034h], edx
mov ecx, dword ptr ds:[unk_b6f9b4]
mov dword ptr [eax + 038h], ecx
mov edx, dword ptr ds:[unk_b6f9bc]
mov dword ptr [eax + 020h], edx
mov ecx, dword ptr ds:[unk_b6f9c0]
mov dword ptr [eax + 024h], ecx
mov edx, dword ptr ds:[unk_b6f9c4]
mov dword ptr [eax + 028h], edx
mov ecx, dword ptr ds:[unk_b6f99c]
mov dword ptr [eax + 010h], ecx
mov edx, dword ptr ds:[unk_b6f9a0]
mov dword ptr [eax + 014h], edx
mov ecx, dword ptr ds:[unk_b6f9a4]
mov dword ptr [eax + 018h], ecx
fmul dword ptr [esi + 04Ch]
fld dword ptr ds:[unk_97f678]
mov dword ptr [esp + 064h], edi
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fstp dword ptr ds:[unk_97f678]
fld dword ptr [esp + 070h]
fmul dword ptr [esi + 050h]
fld dword ptr ds:[unk_97f674]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fstp dword ptr ds:[unk_97f674]
fld dword ptr [esp + 070h]
fmul dword ptr [esi + 054h]
fld dword ptr ds:[unk_97f670]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fstp dword ptr ds:[unk_97f670]
mov cl, byte ptr [esi + 1]
test cl, cl
setne dl
mov byte ptr ds:[unk_97f66d], dl
mov eax, dword ptr [ebx]
add eax, 058h
lea ecx, [esp + 014h]
mov dword ptr [ebx], eax
call near ptr _ZN7CMatrixD2Ev
db 0E9h,07Eh,0F5h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fe32:
xor eax, eax
mov al, byte ptr [esi + 2]
xor ecx, ecx
mov cl, byte ptr [esi + 1]
push 0
push eax
push ecx
call near ptr _ZN6CClock12SetGameClockEhhh
mov eax, dword ptr [ebx]
add esp, 0Ch
add eax, 4
mov dword ptr [ebx], eax
db 0E9h,05Ch,0F5h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fe54:
movzx dx, byte ptr [esi + 1]
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], dx
movzx ax, byte ptr [esi + 2]
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
mov ecx, dword ptr [esi + 4]
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], ecx
add dword ptr [ebx], 8
db 0E9h,034h,0F5h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fe7c:
mov eax, dword ptr [esp + 074h]
test eax, eax
je short loc_45fe89
mov edx, dword ptr [esi + 4]
mov dword ptr [eax], edx
loc_45fe89:
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
add dword ptr [ebx], 8
db 0E9h,017h,0F5h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fe99:
movzx ecx, byte ptr [esi + 3]
imul ecx, ecx, 02Ch
mov byte ptr [ecx + unk_c7c760], 1
movzx edx, byte ptr [esi + 3]
mov eax, dword ptr [esi + 4]
imul edx, edx, 02Ch
mov dword ptr [edx + unk_c7c748], eax
movzx ecx, byte ptr [esi + 3]
mov edx, dword ptr [esi + 8]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + unk_c7c74c], edx
movzx eax, byte ptr [esi + 3]
mov ecx, dword ptr [esi + 0Ch]
imul eax, eax, 02Ch
mov dword ptr [eax + unk_c7c750], ecx
movzx edx, byte ptr [esi + 3]
mov eax, dword ptr [esi + 010h]
imul edx, edx, 02Ch
mov dword ptr [edx + unk_c7c754], eax
movzx ecx, byte ptr [esi + 3]
mov edx, dword ptr [esi + 014h]
imul ecx, ecx, 02Ch
mov dword ptr [ecx + unk_c7c758], edx
movzx eax, byte ptr [esi + 3]
mov ecx, dword ptr [esi + 018h]
imul eax, eax, 02Ch
mov dword ptr [eax + unk_c7c75c], ecx
add dword ptr [ebx], 01Ch
db 0E9h,0A1h,0F4h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ff0f:
mov edx, dword ptr [esi + 4]
mov dword ptr ds:[unk_b6f084], edx
mov eax, dword ptr [esi + 8]
mov dword ptr ds:[unk_b6f154], eax
mov cl, byte ptr [esi + 0Dh]
and cl, 1
mov byte ptr ds:[_ZN10CSpecialFX9bVideoCamE], cl
mov dl, byte ptr [esi + 0Dh]
shr dl, 1
and dl, 1
mov byte ptr ds:[_ZN10CSpecialFX8bLiftCamE], dl
movzx eax, byte ptr [esi + 0Ch]
mov dword ptr ds:[_ZN5CGame8currAreaE], eax
add dword ptr [ebx], 010h
db 0E9h,065h,0F4h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ff4b:
movsx ecx, word ptr [esi + 2]
mov eax, dword ptr [ecx*4 + _ZN7CReplay19m_PedPoolConversionE]
test eax, eax
jl short loc_45ff88
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
jne short loc_45ff88
mov edx, dword ptr [ecx]
imul eax, eax, 07C4h
add eax, edx
mov esi, eax
je short loc_45ff88
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
loc_45ff88:
add dword ptr [ebx], 4
db 0E9h,020h,0F4h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ff90:
movsx ecx, word ptr [esi + 2]
mov eax, dword ptr [ecx*4 + _ZN7CReplay23m_VehiclePoolConversionE]
test eax, eax
jl short loc_45ffdc
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_45ffbc
mov eax, dword ptr [ebx]
xor ebp, ebp
add eax, 4
mov dword ptr [ebx], eax
db 0E9h,0F4h,0F3h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ffbc:
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
mov ebp, eax
je short loc_45ffdc
push ebp
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [ebp]
add esp, 4
push 1
mov ecx, ebp
call dword ptr [eax]
loc_45ffdc:
add dword ptr [ebx], 4
db 0E9h,0CCh,0F3h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ffe4:
add ecx, 078h
mov dword ptr [ebx], ecx
db 0E9h,0C2h,0F3h,0FFh,0FFh ; jmp 0x45f3b0
loc_45ffee:
add ecx, 4
mov dword ptr [ebx], ecx
db 0E9h,0B8h,0F3h,0FFh,0FFh ; jmp 0x45f3b0
loc_45fff8:
movzx eax, byte ptr [ebx + 8]
cmp byte ptr [eax + unk_97fb7c], 2
je short loc_460032
inc eax
and eax, 080000007h
jns short loc_460012
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_460012:
movzx ecx, al
imul ecx, ecx, 0186A0h
add ecx, offset _ZN7CReplay7BuffersE
mov byte ptr [ebx + 8], al
mov dword ptr [ebx], 0
mov dword ptr [ebx + 4], ecx
db 0E9h,07Eh,0F3h,0FFh,0FFh ; jmp 0x45f3b0
loc_460032:
call near ptr _ZN7CReplay14FinishPlaybackEv
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr fs:[0], ecx
add esp, 058h
ret
loc_46004c:
add dword ptr [ebx], 4
call near ptr sub_45d060
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
pop ebp
xor al, al
pop ebx
mov dword ptr fs:[0], ecx
add esp, 058h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_45F3CA:
dd offset loc_45fff8
dd offset loc_45f3d1
dd offset loc_45f77b
dd offset loc_45fc5b
dd offset loc_45fc74
dd offset loc_45fcc2
dd offset loc_45fe32
dd offset loc_45fe54
dd offset loc_45ffee
dd offset loc_45fe7c
dd offset loc_45fe99
dd offset def_45F3CA
dd offset loc_45ff0f
dd offset loc_45ff90
dd offset loc_45ff4b
dd offset loc_45f8ae
dd offset loc_45f63d
dd offset loc_45f9e1
dd offset loc_45fb28
dd offset loc_45ffe4
jpt_45F421:
dd offset loc_45f4a0
dd offset loc_45f548
dd offset loc_45f513
dd offset def_45F421
dd offset def_45F421
dd offset loc_45f464
dd offset loc_45f428
dd offset def_45F421
dd offset def_45F421
dd offset def_45F421
dd offset def_45F421
dd offset loc_45f4de
nop
nop
nop
nop
.text ends
end

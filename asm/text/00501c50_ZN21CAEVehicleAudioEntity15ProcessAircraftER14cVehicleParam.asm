.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity13ProcessAIHeliER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity13ProcessAIPropER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity15ProcessDummyJetER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity16ProcessDummyHeliER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity16ProcessDummyPropER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity16ProcessPlayerJetER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity17ProcessPlayerHeliER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity17ProcessPlayerPropER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv:near
extern _ZN21CAEVehicleAudioEntity20ProcessDummySeaPlaneER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity21ProcessPlayerSeaPlaneER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE:byte
public _ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams
public loc_501c90
public loc_501c94
public loc_501c96
public loc_501cd5
public loc_501cdf
public loc_501d08
public loc_501d12
public loc_501d23
public loc_501d43
public loc_501d50
public loc_501d84
public loc_501d99
public loc_501da3
public loc_501daa
public loc_501dab
public loc_501db0
public loc_501db8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams:
push esi
push 013h
mov esi, ecx
push 08Ah
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
db 0Fh,084h,03Fh,01h,00h,00h ; je 0x501dab
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 010h]
movsx eax, word ptr [edx + 022h]
add eax, 0FFFFFDF9h
cmp eax, 049h
push ebx
db 077h,012h ; ja 0x501c94
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x501db8]
dd offset loc_501db8
db 0FFh,024h,085h,0B0h,01Dh,050h,00h ; jmp dword ptr [eax*4 + 0x501db0]
loc_501c90:
mov bl, 1
jmp short loc_501c96
loc_501c94:
xor bl, bl
loc_501c96:
movsx eax, byte ptr [esi + 080h]
sub eax, 4
je near ptr loc_501d50
dec eax
je short loc_501cdf
dec eax
jne near ptr loc_501daa
mov al, byte ptr [esi + 0A8h]
test al, al
jne near ptr loc_501daa
mov al, byte ptr [esi + 0A5h]
test al, al
push ecx
mov ecx, esi
je short loc_501cd5
call near ptr _ZN21CAEVehicleAudioEntity21ProcessPlayerSeaPlaneER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501cd5:
call near ptr _ZN21CAEVehicleAudioEntity20ProcessDummySeaPlaneER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501cdf:
mov al, byte ptr [esi + 0A8h]
test al, al
jne near ptr loc_501daa
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_501d12
test bl, bl
push ecx
mov ecx, esi
je short loc_501d08
call near ptr _ZN21CAEVehicleAudioEntity16ProcessPlayerJetER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d08:
call near ptr _ZN21CAEVehicleAudioEntity17ProcessPlayerPropER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d12:
test bl, bl
je short loc_501d23
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity15ProcessDummyJetER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d23:
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 018h
je short loc_501d43
mov al, byte ptr [edx + 0424h]
test al, al
jge short loc_501d43
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16ProcessDummyPropER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d43:
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity13ProcessAIPropER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d50:
mov al, byte ptr [esi + 0A8h]
test al, al
jne short loc_501daa
mov al, byte ptr ds:[_ZN21CAEVehicleAudioEntity21s_HelicoptorsDisabledE]
test al, al
jne short loc_501da3
mov al, byte ptr [esi + 0BDh]
test al, al
jne short loc_501da3
mov al, byte ptr [esi + 0A5h]
test al, al
push ecx
mov ecx, esi
je short loc_501d84
call near ptr _ZN21CAEVehicleAudioEntity17ProcessPlayerHeliER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d84:
mov dl, byte ptr [edx + 036h]
and dl, 0F8h
cmp dl, 018h
jne short loc_501d99
call near ptr _ZN21CAEVehicleAudioEntity13ProcessAIHeliER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501d99:
call near ptr _ZN21CAEVehicleAudioEntity16ProcessDummyHeliER14cVehicleParams
pop ebx
pop esi
ret 4
loc_501da3:
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18JustWreckedVehicleEv
loc_501daa:
pop ebx
loc_501dab:
pop esi
ret 4
db 090h
loc_501db0:
dd offset loc_501c90
db 094h,01Ch,050h,00h
loc_501db8:
db 00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

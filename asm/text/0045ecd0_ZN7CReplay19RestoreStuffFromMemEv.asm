.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern TheCamera:byte
extern _ZN11CPlayerInfoaSERKS_:near
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation13ms_nTotalPedsE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation16ms_nNumEmergencyE:byte
extern _ZN11CPopulation16ms_nTotalCivPedsE:byte
extern _ZN11CPopulation17ms_nTotalGangPedsE:byte
extern _ZN11CPopulation20ms_nTotalMissionPedsE:byte
extern _ZN11CPopulation25ms_nTotalCarPassengerPedsE:byte
extern _ZN14CPlayerPedData14DeAllocateDataEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock12SetGameClockEhhh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern _ZN6CTimer30m_snPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN6CTimer32m_snPPPreviousTimeInMillisecondsE:byte
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay10PlayerInfoE:byte
extern _ZN7CReplay10pStoredCamE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _ZdlPv:near
extern unk_97fa68:byte
extern unk_97fa6c:byte
extern unk_97fa70:byte
extern unk_97fa74:byte
extern unk_97fa78:byte
extern unk_97faa8:byte
extern unk_97faac:byte
extern unk_97fab0:byte
extern unk_97fab4:byte
extern unk_97fab8:byte
extern unk_97fae4:byte
extern unk_97fae8:byte
extern unk_97faec:byte
extern unk_97faee:byte
extern unk_97faef:byte
extern unk_97fb34:byte
extern unk_97fb38:byte
extern unk_97fb3c:byte
extern unk_97fb44:byte
extern unk_97fb48:byte
extern unk_97fb4c:byte
extern unk_97fb50:byte
extern unk_97fb54:byte
extern unk_97fb58:byte
extern unk_97fb5c:byte
extern unk_97fb60:byte
extern unk_a430b4:byte
extern unk_a430b8:byte
extern unk_a430bc:byte
extern unk_a43234:byte
public _ZN7CReplay19RestoreStuffFromMemEv
public loc_45ece6
public loc_45ed10
public loc_45ed23
public loc_45ed2c
public loc_45ed31
public loc_45ed3f
public loc_45ed51
public loc_45ed7b
public loc_45ed83
public loc_45ed88
public loc_45ed98
.text segment byte public use32 'CODE'
_ZN7CReplay19RestoreStuffFromMemEv:
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr [eax + 8]
push ebx
push ebp
push esi
push edi
xor ebx, ebx
xor edi, edi
cmp ecx, ebx
jle short loc_45ed3f
xor ebp, ebp
loc_45ece6:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_45ed31
mov esi, dword ptr [eax]
add esi, ebp
je short loc_45ed31
test dword ptr [esi + 0478h], 0200000h
je short loc_45ed23
mov ecx, dword ptr [esi + 0480h]
cmp ecx, ebx
je short loc_45ed10
call near ptr _ZN14CPlayerPedData14DeAllocateDataEv
loc_45ed10:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
jmp short loc_45ed2c
loc_45ed23:
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_45ed2c:
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_45ed31:
mov ecx, dword ptr [eax + 8]
inc edi
add ebp, 07C4h
cmp edi, ecx
jl short loc_45ece6
loc_45ed3f:
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov ecx, dword ptr [eax + 8]
xor edi, edi
cmp ecx, ebx
jle short loc_45ed98
xor ebp, ebp
mov bl, 8
loc_45ed51:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_45ed88
mov esi, dword ptr [eax]
add esi, ebp
je short loc_45ed88
test byte ptr [esi + 042Fh], bl
push esi
je short loc_45ed7b
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
jmp short loc_45ed83
loc_45ed7b:
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_45ed83:
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_45ed88:
mov ecx, dword ptr [eax + 8]
inc edi
add ebp, 0A18h
cmp edi, ecx
jl short loc_45ed51
xor ebx, ebx
loc_45ed98:
mov eax, dword ptr ds:[_ZN7CReplay10pStoredCamE]
mov esi, eax
mov ecx, 035Eh
mov edi, offset TheCamera
push eax
rep movsd
call near ptr _ZdlPv
add esp, 4
push offset _ZN7CReplay10PlayerInfoE
mov ecx, offset _ZN6CWorld7PlayersE
mov dword ptr ds:[_ZN7CReplay10pStoredCamE], ebx
call near ptr _ZN11CPlayerInfoaSERKS_
mov eax, dword ptr ds:[unk_97fb60]
mov edx, dword ptr ds:[unk_97fb58]
mov ecx, dword ptr ds:[unk_97fb5c]
mov dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
mov eax, dword ptr ds:[unk_97fb54]
mov dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE], eax
mov eax, dword ptr ds:[unk_97fb48]
mov dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE], eax
mov eax, dword ptr ds:[unk_97fb38]
mov dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE], edx
mov edx, dword ptr ds:[unk_97fb4c]
mov dword ptr ds:[_ZN6CTimer12ms_fTimeStepE], eax
mov dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE], edx
mov edx, dword ptr ds:[unk_97fb3c]
xor eax, eax
mov al, byte ptr ds:[unk_97faee]
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], edx
inc al
mov dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped], ecx
mov ecx, dword ptr ds:[unk_97fb50]
xor edx, edx
mov dl, byte ptr ds:[unk_97faef]
mov dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE], ecx
mov ecx, dword ptr ds:[unk_97fb44]
push ebx
mov dword ptr ds:[_ZN6CTimer14m_FrameCounterE], ecx
mov ecx, dword ptr ds:[unk_97fb34]
push eax
push edx
mov dword ptr ds:[unk_a430b4], ebx
mov dword ptr ds:[unk_a430b8], ebx
mov dword ptr ds:[unk_a430bc], ebx
mov dword ptr ds:[unk_a43234], ebx
mov dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE], ecx
mov byte ptr ds:[unk_97faee], al
call near ptr _ZN6CClock12SetGameClockEhhh
mov ax, word ptr ds:[unk_97faec]
mov cx, word ptr ds:[unk_97fae8]
mov edx, dword ptr ds:[unk_97fae4]
mov word ptr ds:[_ZN8CWeather14OldWeatherTypeE], ax
movzx eax, byte ptr ds:[unk_97fab8]
add esp, 0Ch
mov word ptr ds:[_ZN8CWeather14NewWeatherTypeE], cx
mov ecx, dword ptr ds:[unk_97fab4]
mov dword ptr ds:[_ZN8CWeather18InterpolationValueE], edx
mov edx, dword ptr ds:[unk_97fab0]
mov dword ptr ds:[_ZN5CGame8currAreaE], eax
mov eax, dword ptr ds:[unk_97faac]
pop edi
mov dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE], ecx
mov ecx, dword ptr ds:[unk_97faa8]
mov dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE], edx
mov edx, dword ptr ds:[unk_97fa78]
mov dword ptr ds:[_ZN11CPopulation10ms_nNumCopE], eax
mov eax, dword ptr ds:[unk_97fa74]
pop esi
mov dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE], ecx
mov ecx, dword ptr ds:[unk_97fa70]
mov dword ptr ds:[_ZN11CPopulation25ms_nTotalCarPassengerPedsE], edx
mov edx, dword ptr ds:[unk_97fa6c]
mov dword ptr ds:[_ZN11CPopulation16ms_nTotalCivPedsE], eax
mov eax, dword ptr ds:[unk_97fa68]
pop ebp
mov dword ptr ds:[_ZN11CPopulation17ms_nTotalGangPedsE], ecx
mov dword ptr ds:[_ZN11CPopulation13ms_nTotalPedsE], edx
mov dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE], eax
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end

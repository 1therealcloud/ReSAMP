.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTimer__m_snTimeInMillisecondsNonClipped:byte
extern TheCamera:byte
extern _ZN11CPlayerInfoaSERKS_:near
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation11ms_nNumGangE:byte
extern _ZN11CPopulation13ms_nTotalPedsE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation14ms_nNumDealersE:byte
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation16ms_nNumEmergencyE:byte
extern _ZN11CPopulation16ms_nTotalCivPedsE:byte
extern _ZN11CPopulation17ms_nTotalGangPedsE:byte
extern _ZN11CPopulation20ms_nTotalMissionPedsE:byte
extern _ZN11CPopulation25ms_nTotalCarPassengerPedsE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CClock20ms_nGameClockMinutesE:byte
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
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CReplay10PlayerInfoE:byte
extern _ZN7CReplay10pStoredCamE:byte
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern _ZN8CWeather18InterpolationValueE:byte
extern _Znaj:near
extern unk_97fa68:byte
extern unk_97fa6c:byte
extern unk_97fa70:byte
extern unk_97fa74:byte
extern unk_97fa78:byte
extern unk_97fa7c:byte
extern unk_97fa80:byte
extern unk_97fa84:byte
extern unk_97fa88:byte
extern unk_97fa8c:byte
extern unk_97fa90:byte
extern unk_97fa94:byte
extern unk_97fa98:byte
extern unk_97fa9c:byte
extern unk_97faa0:byte
extern unk_97faa4:byte
extern unk_97faa8:byte
extern unk_97faac:byte
extern unk_97fab0:byte
extern unk_97fab4:byte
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
extern unk_b7cd9c:byte
extern unk_b7cda0:byte
extern unk_b7cda4:byte
extern unk_b7cde4:byte
extern unk_b7cde8:byte
extern unk_b7cf1c:byte
extern unk_c0ec40:byte
extern unk_c0ec44:byte
extern unk_c0ec48:byte
extern unk_c0ec4c:byte
extern unk_c0ec50:byte
extern unk_c0ec54:byte
extern unk_c0ec58:byte
extern unk_c0ec5c:byte
extern unk_c0ec60:byte
public _ZN7CReplay15StoreStuffInMemEv
.text segment byte public use32 'CODE'
_ZN7CReplay15StoreStuffInMemEv:
push esi
push edi
push 0D78h
call near ptr _Znaj
mov edi, eax
add esp, 4
mov dword ptr ds:[_ZN7CReplay10pStoredCamE], eax
mov ecx, 035Eh
mov esi, offset TheCamera
rep movsd
push offset _ZN6CWorld7PlayersE
mov ecx, offset _ZN7CReplay10PlayerInfoE
call near ptr _ZN11CPlayerInfoaSERKS_
mov ecx, dword ptr ds:[CTimer__m_snTimeInMillisecondsNonClipped]
mov edx, dword ptr ds:[_ZN6CTimer30m_snPreviousTimeInMillisecondsE]
xor eax, eax
mov dword ptr ds:[unk_b7cd9c], eax
mov dword ptr ds:[unk_b7cda0], eax
mov dword ptr ds:[unk_b7cda4], eax
mov dword ptr ds:[unk_b7cf1c], eax
mov dword ptr ds:[unk_b7cde4], eax
mov dword ptr ds:[unk_b7cde8], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr ds:[unk_97fb60], eax
mov eax, dword ptr ds:[_ZN6CTimer31m_snPPreviousTimeInMillisecondsE]
mov dword ptr ds:[unk_97fb5c], ecx
mov ecx, dword ptr ds:[_ZN6CTimer32m_snPPPreviousTimeInMillisecondsE]
mov dword ptr ds:[unk_97fb58], edx
mov edx, dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE]
mov dword ptr ds:[unk_97fb54], eax
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov dword ptr ds:[unk_97fb50], ecx
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov dword ptr ds:[unk_97fb4c], edx
mov edx, dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
mov dword ptr ds:[unk_97fb48], eax
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr ds:[unk_97fb44], ecx
mov ecx, dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
mov dword ptr ds:[unk_97fb3c], edx
mov dl, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
mov dword ptr ds:[unk_97fb38], eax
mov al, byte ptr ds:[_ZN6CClock20ms_nGameClockMinutesE]
mov dword ptr ds:[unk_97fb34], ecx
mov cx, word ptr ds:[_ZN8CWeather14OldWeatherTypeE]
mov byte ptr ds:[unk_97faef], dl
mov dx, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov byte ptr ds:[unk_97faee], al
mov eax, dword ptr ds:[_ZN8CWeather18InterpolationValueE]
mov word ptr ds:[unk_97faec], cx
mov ecx, dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
mov word ptr ds:[unk_97fae8], dx
mov edx, dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
mov dword ptr ds:[unk_97fae4], eax
mov eax, dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
mov dword ptr ds:[unk_97fab4], ecx
mov ecx, dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE]
mov dword ptr ds:[unk_97fab0], edx
mov edx, dword ptr ds:[_ZN11CPopulation14ms_nNumDealersE]
mov dword ptr ds:[unk_97faac], eax
mov eax, dword ptr ds:[_ZN11CPopulation11ms_nNumGangE]
mov dword ptr ds:[unk_97faa8], ecx
mov ecx, dword ptr ds:[unk_c0ec40]
mov dword ptr ds:[unk_97fa7c], edx
mov edx, dword ptr ds:[unk_c0ec44]
mov dword ptr ds:[unk_97fa80], eax
mov eax, dword ptr ds:[unk_c0ec48]
mov dword ptr ds:[unk_97fa84], ecx
mov ecx, dword ptr ds:[unk_c0ec4c]
mov dword ptr ds:[unk_97fa88], edx
mov edx, dword ptr ds:[unk_c0ec50]
mov dword ptr ds:[unk_97fa8c], eax
mov eax, dword ptr ds:[unk_c0ec54]
mov dword ptr ds:[unk_97fa90], ecx
mov ecx, dword ptr ds:[unk_c0ec58]
mov dword ptr ds:[unk_97fa94], edx
mov edx, dword ptr ds:[unk_c0ec5c]
mov dword ptr ds:[unk_97fa98], eax
mov eax, dword ptr ds:[unk_c0ec60]
mov dword ptr ds:[unk_97fa9c], ecx
mov dword ptr ds:[unk_97faa0], edx
mov ecx, dword ptr ds:[_ZN11CPopulation25ms_nTotalCarPassengerPedsE]
mov edx, dword ptr ds:[_ZN11CPopulation16ms_nTotalCivPedsE]
mov dword ptr ds:[unk_97faa4], eax
mov eax, dword ptr ds:[_ZN11CPopulation17ms_nTotalGangPedsE]
mov dword ptr ds:[unk_97fa78], ecx
mov ecx, dword ptr ds:[_ZN11CPopulation13ms_nTotalPedsE]
mov dword ptr ds:[unk_97fa74], edx
mov edx, dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE]
pop edi
mov dword ptr ds:[unk_97fa70], eax
mov dword ptr ds:[unk_97fa6c], ecx
mov dword ptr ds:[unk_97fa68], edx
pop esi
ret
.text ends
end

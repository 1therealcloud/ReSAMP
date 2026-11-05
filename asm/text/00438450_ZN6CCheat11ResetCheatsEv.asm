.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat13m_CheatStringE:byte
extern _ZN6CCheat15m_aCheatsActiveE:byte
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZN8CWeather14ReleaseWeatherEv:near
public _ZN6CCheat11ResetCheatsEv
.text segment byte public use32 'CODE'
_ZN6CCheat11ResetCheatsEv:
push edi
xor eax, eax
mov ecx, 017h
mov edi, offset _ZN6CCheat15m_aCheatsActiveE
rep stosd
call near ptr _ZN8CWeather14ReleaseWeatherEv
xor al, al
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
mov byte ptr ds:[_ZN6CCheat13m_CheatStringE], al
mov byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE], al
pop edi
ret
db 090h,090h,090h,090h
.text ends
end

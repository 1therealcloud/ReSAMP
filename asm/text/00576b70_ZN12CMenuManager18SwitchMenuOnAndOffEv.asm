.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern DInput_InitMouseDevice:near
extern TheCamera:byte
extern _CGamma__setGamma:near
extern _DIReleaseMouse:near
extern _Z13FindPlayerPedi:near
extern _Z19DoRWStuffEndOfFrameb:near
extern _Z21DoRWStuffStartOfFramesssssss:near
extern _ZN11CMenuSystem13SwitchOffMenuEh:near
extern _ZN12CAudioEngine23IsRadioRetuneInProgressEv:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CAudioEngine7ServiceEv:near
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN12CMenuManager10InitialiseEv:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN12CMenuManager14UnloadTexturesEv:near
extern _ZN12CMenuManager15LoadAllTexturesEv:near
extern _ZN4CPad17ClearMouseHistoryEv:near
extern _ZN4CPad20ClearKeyBoardHistoryEv:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CTimer12EndUserPauseEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer6UpdateEv:near
extern _ZN7CCamera11ProcessFadeEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CReplay4ModeE:byte
extern _isCurrentModeFullscreen:near
extern gamma:byte
extern unk_863a44:byte
extern unk_b6f065:byte
extern unk_b73138:byte
extern unk_b733a8:byte
extern unk_ba827c:byte
public _ZN12CMenuManager18SwitchMenuOnAndOffEv
public loc_576b8f
public loc_576bc7
public loc_576bd5
public loc_576c07
public loc_576c27
public loc_576c3c
public loc_576c45
public loc_576c82
public loc_576cdd
public loc_576da9
public loc_576ddd
public loc_576dde
public loc_576e07
public loc_576eca
public loc_576ef1
public loc_576f9a
public loc_576fc3
public loc_576fca
public loc_576fcd
.text segment byte public use32 'CODE'
_ZN12CMenuManager18SwitchMenuOnAndOffEv:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 05Ch]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je short loc_576b8f
mov al, byte ptr [esi + 015Dh]
cmp al, 029h
je short loc_576b8f
cmp al, 010h
je short loc_576b8f
cmp al, 016h
jne short loc_576bc7
loc_576b8f:
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733a8], bx
je short loc_576bc7
cmp word ptr ds:[unk_b73138], bx
jne short loc_576bc7
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_576bc7
cmp byte ptr ds:[unk_b6f065], bl
je short loc_576bd5
cmp byte ptr [esi + 034h], bl
jne short loc_576bd5
loc_576bc7:
cmp byte ptr [esi + 032h], bl
jne short loc_576bd5
cmp byte ptr [esi + 033h], bl
je near ptr loc_576ef1
loc_576bd5:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine23IsRadioRetuneInProgressEv
test al, al
jne near ptr loc_576ef1
mov al, byte ptr [esi + 015Dh]
cmp al, 012h
je near ptr loc_576fcd
cmp al, 0Eh
je near ptr loc_576fcd
cmp byte ptr [esi + 035h], bl
je short loc_576c07
cmp byte ptr [esi + 033h], bl
jne short loc_576c27
loc_576c07:
cmp byte ptr [esi + 060h], bl
jne short loc_576c27
push 03F800000h
push ebx
push ebx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7ServiceEv
loc_576c27:
mov cl, byte ptr [esi + 05Ch]
mov al, byte ptr [esi + 032h]
db 03Ah,0CBh ; cmp cl, bl
sete cl
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esi + 05Ch], cl
je short loc_576c3c
mov byte ptr [esi + 05Ch], bl
loc_576c3c:
cmp byte ptr [esi + 033h], bl
je short loc_576c45
mov byte ptr [esi + 05Ch], 1
loc_576c45:
cmp byte ptr [esi + 05Ch], bl
jne near ptr loc_576e07
push ebx
push ebx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push ebx
push 023h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
xor eax, eax
mov al, byte ptr [esi + 030h]
db 03Ah,0C3h ; cmp al, bl
jl short loc_576c82
push eax
call near ptr _ZN11CMenuSystem13SwitchOffMenuEh
add esp, 4
mov byte ptr [esi + 030h], 09Dh
loc_576c82:
movzx edx, byte ptr [esi + 0EAh]
push 1
push ebx
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
call near ptr _ZN4CPad20ClearKeyBoardHistoryEv
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 8
mov ecx, eax
call near ptr _ZN4CPad17ClearMouseHistoryEv
call near ptr _isCurrentModeFullscreen
test al, al
je short loc_576cdd
call near ptr _DIReleaseMouse
push 1
call near ptr DInput_InitMouseDevice
add esp, 4
loc_576cdd:
mov ecx, esi
mov dword ptr [esi + 4], 043160000h
call near ptr _ZN12CMenuManager12SaveSettingsEv
mov ecx, esi
mov dword ptr [esi + 0F0h], ebx
mov dword ptr [esi + 0ECh], ebx
mov byte ptr [esi + 01AE8h], bl
mov byte ptr [esi + 032h], bl
mov byte ptr [esi + 033h], bl
mov byte ptr [esi + 01B09h], bl
mov byte ptr [esi + 05Fh], bl
call near ptr _ZN12CMenuManager14UnloadTexturesEv
call near ptr _ZN6CTimer12EndUserPauseEv
call near ptr _ZN6CTimer6UpdateEv
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
mov byte ptr [eax + 0117h], 1
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
push 1
mov dword ptr [eax + 0120h], ebx
call near ptr _ZN4CPad6GetPadEi
mov dword ptr [eax + 0120h], ebx
fild dword ptr [esi + 03Ch]
add esp, 0Ch
push 1
fmul dword ptr ds:[unk_863a44]
push ecx
mov ecx, offset gamma
fstp dword ptr [esp]
call near ptr _CGamma__setGamma
cmp byte ptr [esi + 0F4h], bl
je short loc_576dde
push edi
push -1
call near ptr _Z13FindPlayerPedi
movsx ecx, byte ptr [eax + 0718h]
mov edx, ecx
imul edx, edx, 01Ch
mov edi, dword ptr [edx + eax*1 + 05A0h]
add esp, 4
cmp edi, 02Bh
jne short loc_576da9
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 034h
imul ecx, ecx, 01Ch
cmp edx, dword ptr [ecx + eax*1]
jb short loc_576ddd
loc_576da9:
push ebx
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11ProcessFadeEv
push 1
push 03E4CCCCDh
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
loc_576ddd:
pop edi
loc_576dde:
movzx eax, byte ptr [esi + 0EAh]
push eax
mov byte ptr [esi + 0F4h], bl
call near ptr _ZN4CPad6GetPadEi
mov cx, word ptr ds:[unk_ba827c]
add esp, 4
mov word ptr [eax + 010Eh], cx
jmp near ptr loc_576ef1
loc_576e07:
cmp byte ptr [esi + 0F4h], bl
jne near ptr loc_576ef1
push 0FFh
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
call near ptr _Z21DoRWStuffStartOfFramesssssss
call near ptr _Z19DoRWStuffEndOfFrameb
push 0FFh
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
call near ptr _Z21DoRWStuffStartOfFramesssssss
call near ptr _Z19DoRWStuffEndOfFrameb
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
movzx ecx, byte ptr [esi + 0EAh]
mov ax, word ptr [eax + 010Eh]
push ecx
mov word ptr ds:[unk_ba827c], ax
call near ptr _ZN4CPad6GetPadEi
add esp, 040h
mov word ptr [eax + 010Eh], 1
movzx edx, byte ptr [esi + 0EAh]
push 1
push ebx
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
movzx eax, byte ptr [esi + 0EAh]
push eax
call near ptr _ZN4CPad6GetPadEi
call near ptr _ZN4CPad20ClearKeyBoardHistoryEv
movzx ecx, byte ptr [esi + 0EAh]
push ecx
call near ptr _ZN4CPad6GetPadEi
add esp, 8
mov ecx, eax
call near ptr _ZN4CPad17ClearMouseHistoryEv
call near ptr _isCurrentModeFullscreen
test al, al
je short loc_576eca
call near ptr _DIReleaseMouse
push ebx
call near ptr DInput_InitMouseDevice
add esp, 4
loc_576eca:
mov ecx, esi
call near ptr _ZN12CMenuManager10InitialiseEv
mov ecx, esi
call near ptr _ZN12CMenuManager15LoadAllTexturesEv
fild dword ptr [esi + 03Ch]
push 1
push ecx
fmul dword ptr ds:[unk_863a44]
mov ecx, offset gamma
fstp dword ptr [esp]
call near ptr _CGamma__setGamma
loc_576ef1:
cmp byte ptr [esi + 05Fh], bl
je near ptr loc_576fca
push 0FFh
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
call near ptr _Z21DoRWStuffStartOfFramesssssss
call near ptr _Z19DoRWStuffEndOfFrameb
push 0FFh
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
call near ptr _Z21DoRWStuffStartOfFramesssssss
add esp, 038h
call near ptr _Z19DoRWStuffEndOfFrameb
push 03F800000h
push ebx
push ebx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7ServiceEv
movzx edx, byte ptr [esi + 0EAh]
push edx
call near ptr _ZN4CPad6GetPadEi
movzx ecx, byte ptr [esi + 0EAh]
mov ax, word ptr [eax + 010Eh]
push ecx
mov word ptr ds:[unk_ba827c], ax
call near ptr _ZN4CPad6GetPadEi
mov word ptr [eax + 010Eh], 1
add esp, 8
mov byte ptr [esi + 05Fh], bl
mov byte ptr [esi + 05Ch], 1
mov byte ptr [esi + 0F4h], 1
call near ptr _isCurrentModeFullscreen
test al, al
je short loc_576f9a
call near ptr _DIReleaseMouse
push ebx
call near ptr DInput_InitMouseDevice
add esp, 4
loc_576f9a:
mov ecx, esi
call near ptr _ZN12CMenuManager10InitialiseEv
mov ecx, esi
call near ptr _ZN12CMenuManager15LoadAllTexturesEv
cmp byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE], bl
mov dword ptr [esi + 054h], ebx
je short loc_576fc3
mov byte ptr [esi + 033h], bl
mov byte ptr [esi + 032h], bl
mov byte ptr [esi + 015Dh], 016h
pop esi
pop ebx
ret
loc_576fc3:
mov byte ptr [esi + 015Dh], 010h
loc_576fca:
mov byte ptr [esi + 033h], bl
loc_576fcd:
mov byte ptr [esi + 032h], bl
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPad__IsTabJustPressed:near
extern CPad__isEnterJustPressed:near
extern CPad__isMenuKeyJustPressed:near
extern CPad__isStandardKeyJustPressed:near
extern ControlsManager:byte
extern DInput_InitMouseDevice:near
extern DirectInput8Create:near
extern FrontEndMenuManager:byte
extern GcurSelVM:byte
extern IID_DirectInput8A:byte
extern MousePointerStateHelper:byte
extern MultiByteStr:byte
extern _CGamma__init:near
extern _CommandLineToArgv:near
extern _CreateVideoPlayer:near
extern _ForegroundApp:byte
extern _FreeVideoModeList:near
extern _InitApplication:near
extern _InitInstance:near
extern _ReleaseVideoPlayer:near
extern _RwD3D9GetCaps:near
extern _Z13RsMouseSetPosP5RwV2d:near
extern _Z14InitialiseGamev:near
extern _Z14RsEventHandler7RsEventPv:near
extern _ZN12CAudioEngine16StartLoadingTuneEv:near
extern _ZN12CAudioEngine17IsBeatInfoPresentEv:near
extern _ZN12CAudioEngine21InitialisePostLoadingEv:near
extern _ZN12CAudioEngine8ShutdownEv:near
extern _ZN12CMenuManager14UnloadTexturesEv:near
extern _ZN14CLoadingScreen12LoadSplashesEhh:near
extern _ZN14CLoadingScreen15DoPCTitleFadeInEv:near
extern _ZN14CLoadingScreen16DoPCTitleFadeOutEv:near
extern _ZN14CLoadingScreen4InitEbb:near
extern _ZN14CLoadingScreen8ShutdownEb:near
extern _ZN16CControllerState13CheckForInputEv:near
extern _ZN24CControllerConfigManager12LoadSettingsEi:near
extern _ZN24CControllerConfigManager14ReinitControlsEv:near
extern _ZN24CControllerConfigManager20GetJoyButtonJustDownEv:near
extern _ZN24CControllerConfigManager26MakeControllerActionsBlankEv:near
extern _ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb:near
extern _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv:near
extern _ZN24CMousePointerStateHelper13GetMouseSetUpEv:near
extern _ZN4CPad10UpdatePadsEv:near
extern _ZN4CPad15StopPadsShakingEv:near
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame18ShutDownForRestartEv:near
extern _ZN5CGame24InitialiseWhenRestartingEv:near
extern _ZN5CGame25InitialiseCoreDataAfterRWEv:near
extern _ZN5CGame27InitialiseEssentialsAfterRWEv:near
extern _ZN5CGame8ShutdownEv:near
extern _ZN6CCheat11ResetCheatsEv:near
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern _ZN6CTimer4StopEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern __imp__DestroyWindow@4:byte
extern __imp__DispatchMessageA@4:byte
extern __imp__GetCommandLineA@0:byte
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetWindowPlacement@8:byte
extern __imp__PeekMessageA@20:byte
extern __imp__SetErrorMode@4:byte
extern __imp__SetWindowLongA@12:byte
extern __imp__SetWindowPos@28:byte
extern __imp__ShowCursor@4:byte
extern __imp__ShowWindow@8:byte
extern __imp__Sleep@4:byte
extern __imp__SystemParametersInfoA@16:byte
extern __imp__TranslateMessage@4:byte
extern __imp__UpdateWindow@4:byte
extern _anisotropySupported:byte
extern _diPadInit:near
extern _free:near
extern _isAlreadyRunning:near
extern _videoModeNotSelected:byte
extern aGta_sa_set:byte
extern aMoviesGtatit_0:byte
extern aMoviesGtatitle:byte
extern dontCreateVideoPlayer?:byte
extern gGameState:byte
extern gamma:byte
extern gta_empty_string:byte
extern mediaControl:byte
extern mode:byte
extern nullsub_58:near
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_ba677b:byte
extern unk_ba6794:byte
extern unk_ba67a4:byte
extern unk_ba67a5:byte
extern unk_ba67a6:byte
extern unk_ba67a8:byte
extern unk_ba67c4:byte
extern unk_ba6818:byte
extern unk_ba681c:byte
extern unk_ba6820:byte
extern unk_ba6831:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c1704c:byte
extern unk_c17050:byte
extern unk_c17054:byte
extern unk_c920e8:byte
extern unk_c920ec:byte
extern unk_c92118:byte
public _WinMain@16
public loc_748745
public loc_748751
public loc_748790
public loc_7487a7
public loc_74880a
public loc_748818
public loc_74886c
public loc_74887b
public loc_7488ae
public loc_7488d4
public loc_7488da
public loc_7488e5
public loc_7488fb
public loc_7489cb
public loc_7489d4
public loc_7489f0
public loc_748a41
public loc_748a87
public loc_748aa8
public loc_748af2
public loc_748b08
public loc_748b17
public loc_748b68
public loc_748bbe
public loc_748bc9
public loc_748bd8
public loc_748bf3
public loc_748bf8
public loc_748c0d
public loc_748c1c
public loc_748c3f
public loc_748c65
public loc_748c90
public loc_748ca4
public loc_748cca
public loc_748cdf
public loc_748cf1
public loc_748d1f
public loc_748d36
public loc_748d51
public loc_748d81
public loc_748d98
public loc_748da0
public loc_748da3
public loc_748db3
public loc_748dc1
public loc_748dc9
public loc_748dd5
public loc_748e16
public loc_748e39
public loc_748e4d
public loc_748e62
public loc_748e70
public loc_748ef8
.text segment byte public use32 'CODE'
_WinMain@16:
sub esp, 084h
push ebx
push 2
xor ebx, ebx
push ebx
push ebx
push 02001h
mov byte ptr [esp + 017h], 1
call dword ptr ds:[__imp__SystemParametersInfoA@16]
call near ptr _isAlreadyRunning
test eax, eax
jne short loc_748745
push ebx
push 018h
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
test eax, eax
jne short loc_748751
loc_748745:
xor eax, eax
pop ebx
add esp, 084h
ret 010h
loc_748751:
push ebp
push esi
mov esi, dword ptr [esp + 094h]
push edi
call near ptr _InitApplication
test eax, eax
je near ptr loc_74886c
call dword ptr ds:[__imp__GetCommandLineA@0]
lea ecx, [esp + 014h]
push ecx
call near ptr _CommandLineToArgv
mov ebp, dword ptr [esp + 018h]
mov edi, 1
add esp, 4
cmp ebp, edi
mov dword ptr [esp + 018h], eax
jle short loc_7487a7
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_748790:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + edi*4]
push eax
push 025h
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
inc edi
cmp edi, ebp
jl short loc_748790
loc_7487a7:
push esi
call near ptr _InitInstance
mov ecx, dword ptr ds:[unk_c17054]
mov dword ptr [ecx], eax
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
add esp, 4
cmp ecx, ebx
je near ptr loc_74886c
mov ecx, offset ControlsManager
mov dword ptr [eax + 4], esi
call near ptr _ZN24CControllerConfigManager26MakeControllerActionsBlankEv
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager31InitDefaultControlConfigurationEv
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax + 018h]
add eax, 018h
cmp ecx, ebx
jne short loc_74880a
push ebx
push eax
push offset IID_DirectInput8A
push 0800h
push ebx
call dword ptr ds:[__imp__GetModuleHandleA@4]
push eax
call near ptr DirectInput8Create
cmp eax, ebx
jl short loc_748818
loc_74880a:
push ebx
call near ptr DInput_InitMouseDevice
add esp, 4
call near ptr _diPadInit
loc_748818:
cmp byte ptr ds:[unk_ba6818], bl
sete dl
lea eax, [esp + 034h]
mov ecx, offset MousePointerStateHelper
push edx
push eax
call near ptr _ZN24CMousePointerStateHelper13GetMouseSetUpEv
push eax
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager29InitDefaultControlConfigMouseERK21CMouseControllerStateb
mov ecx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [ecx]
push edx
push 015h
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
test eax, eax
jne short loc_74887b
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
push ecx
call dword ptr ds:[__imp__DestroyWindow@4]
push ebx
push 019h
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
loc_74886c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 084h
ret 010h
loc_74887b:
cmp dword ptr ds:[unk_c92118], ebx
je short loc_7488ae
mov eax, dword ptr ds:[unk_c17054]
cmp dword ptr [eax + 8], ebx
je short loc_7488da
mov edx, dword ptr [eax]
push 080000000h
push -010h
push edx
call dword ptr ds:[__imp__SetWindowLongA@12]
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
push 027h
push ebx
push ebx
push ebx
push ebx
push ebx
push ecx
jmp short loc_7488d4
loc_7488ae:
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx]
push 080000000h
push -010h
push eax
call dword ptr ds:[__imp__SetWindowLongA@12]
mov ecx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [ecx]
push 027h
push ebx
push ebx
push ebx
push ebx
push ebx
push edx
loc_7488d4:
call dword ptr ds:[__imp__SetWindowPos@28]
loc_7488da:
mov edi, 1
cmp ebp, edi
mov esi, edi
jle short loc_7488fb
loc_7488e5:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + esi*4]
push ecx
push edi
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
inc esi
cmp esi, ebp
jl short loc_7488e5
loc_7488fb:
mov edx, dword ptr ds:[unk_c17044]
mov eax, dword ptr ds:[unk_c17048]
lea ecx, [esp + 034h]
push ecx
push ebx
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 040h], ebx
mov dword ptr [esp + 044h], edx
mov dword ptr [esp + 048h], eax
call near ptr _Z14RsEventHandler7RsEventPv
mov ebp, dword ptr ds:[__imp__SystemParametersInfoA@16]
add esp, 8
push 2
push ebx
push ebx
push 011h
call ebp
push 2
push ebx
push ebx
push 056h
call ebp
push 2
push ebx
push ebx
push 055h
call ebp
push 2
lea edx, [esp + 028h]
mov esi, 8
push edx
push esi
push 03Ah
mov dword ptr [esp + 034h], esi
mov dword ptr [esp + 02Ch], esi
call ebp
push 2
lea eax, [esp + 020h]
push eax
push esi
push 03Bh
mov dword ptr [esp + 030h], 0100h
call ebp
mov ecx, dword ptr [esp + 0A4h]
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx]
push ecx
push eax
call dword ptr ds:[__imp__ShowWindow@8]
mov ecx, dword ptr ds:[unk_c17054]
mov edx, dword ptr [ecx]
push edx
call dword ptr ds:[__imp__UpdateWindow@4]
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset mode
push offset aGta_sa_set
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 8
cmp esi, ebx
je short loc_7489d4
push esi
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager12LoadSettingsEi
test al, al
jne short loc_7489cb
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager14ReinitControlsEv
loc_7489cb:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
loc_7489d4:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
push edi
call dword ptr ds:[__imp__SetErrorMode@4]
mov esi, dword ptr [esp + 0A4h]
nop
loc_7489f0:
fild dword ptr ds:[unk_c17044]
lea eax, [esp + 02Ch]
push eax
mov dword ptr ds:[unk_c920e8], edi
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
call near ptr _Z13RsMouseSetPosP5RwV2d
add esp, 4
mov ecx, offset gamma
mov dword ptr [esp + 068h], 02Ch
call near ptr _CGamma__init
cmp dword ptr ds:[unk_c17050], ebx
db 0Fh,085h,094h,03h,00h,00h ; jne 0x748dd5
loc_748a41:
cmp byte ptr ds:[unk_ba67a5], bl
db 0Fh,085h,088h,03h,00h,00h ; jne 0x748dd5
push 3
push ebx
push ebx
push ebx
lea ecx, [esp + 05Ch]
push ecx
call dword ptr ds:[__imp__PeekMessageA@20]
test eax, eax
je short loc_748a87
cmp dword ptr [esp + 050h], 012h
db 0Fh,084h,069h,03h,00h,00h ; je 0x748dd5
lea edx, [esp + 04Ch]
push edx
call dword ptr ds:[__imp__TranslateMessage@4]
lea eax, [esp + 04Ch]
push eax
call dword ptr ds:[__imp__DispatchMessageA@4]
db 0E9h,042h,03h,00h,00h ; jmp 0x748dc9
loc_748a87:
cmp dword ptr ds:[_ForegroundApp], ebx
db 0Fh,084h,020h,03h,00h,00h ; je 0x748db3
mov eax, dword ptr ds:[gGameState]
cmp eax, 9
db 0Fh,087h,02h,03h,00h,00h ; ja 0x748da3
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x748ef8]
dd offset loc_748ef8
loc_748aa8:
push ebx
push edi
call near ptr _ZN14CLoadingScreen12LoadSplashesEhh
push edi
push edi
call near ptr _ZN14CLoadingScreen4InitEbb
call near ptr _ZN14CLoadingScreen15DoPCTitleFadeInEv
call near ptr _ZN14CLoadingScreen16DoPCTitleFadeOutEv
push ebx
call near ptr _ZN14CLoadingScreen8ShutdownEb
push edi
push edi
call near ptr _ZN14CLoadingScreen12LoadSplashesEhh
push edi
push edi
call near ptr _ZN14CLoadingScreen4InitEbb
call near ptr _ZN14CLoadingScreen15DoPCTitleFadeInEv
call near ptr _ZN14CLoadingScreen16DoPCTitleFadeOutEv
push ebx
call near ptr _ZN14CLoadingScreen8ShutdownEb
add esp, 028h
mov dword ptr ds:[gGameState], edi
jmp near ptr loc_748da3
loc_748af2:
cmp dword ptr ds:[dontCreateVideoPlayer?], ebx
jne short loc_748b08
push offset MultiByteStr
push esi
call near ptr _CreateVideoPlayer
add esp, 8
loc_748b08:
mov dword ptr ds:[gGameState], 2
jmp near ptr loc_748da3
loc_748b17:
call near ptr _ZN4CPad10UpdatePadsEv
cmp dword ptr ds:[dontCreateVideoPlayer?], ebx
jne near ptr loc_748bbe
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager20GetJoyButtonJustDownEv
test eax, eax
jne near ptr loc_748bbe
push ebx
call near ptr _ZN4CPad6GetPadEi
mov ecx, eax
add esp, 4
call near ptr _ZN16CControllerState13CheckForInputEv
test al, al
jne short loc_748bbe
push ebx
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
je short loc_748b68
cmp byte ptr ds:[_ZN4CPad23OldMouseControllerStateE], bl
je short loc_748bbe
loc_748b68:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__isEnterJustPressed
test al, al
jne short loc_748bbe
push 020h
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__isStandardKeyJustPressed
test al, al
jne short loc_748bbe
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__isMenuKeyJustPressed
test al, al
jne short loc_748bbe
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__IsTabJustPressed
test al, al
je near ptr loc_748da3
loc_748bbe:
inc dword ptr ds:[gGameState]
jmp near ptr loc_748da3
loc_748bc9:
mov eax, dword ptr ds:[mediaControl]
cmp eax, ebx
je short loc_748bd8
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 024h]
loc_748bd8:
call near ptr _ReleaseVideoPlayer
mov eax, dword ptr ds:[unk_ba67c4]
cmp eax, 0Ch
je short loc_748bf3
cmp eax, 7
je short loc_748bf3
push offset aMoviesGtatitle
jmp short loc_748bf8
loc_748bf3:
push offset aMoviesGtatit_0
loc_748bf8:
push esi
call near ptr _CreateVideoPlayer
mov dword ptr ds:[gGameState], 4
jmp near ptr loc_748da0
loc_748c0d:
mov eax, dword ptr ds:[mediaControl]
cmp eax, ebx
je short loc_748c1c
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 024h]
loc_748c1c:
call near ptr _ReleaseVideoPlayer
push ebx
push edi
call near ptr _ZN14CLoadingScreen4InitEbb
add esp, 8
call near ptr _ZN14CLoadingScreen15DoPCTitleFadeInEv
call near ptr _ZN5CGame27InitialiseEssentialsAfterRWEv
test al, al
jne short loc_748c3f
mov dword ptr ds:[unk_c17050], edi
loc_748c3f:
call near ptr _ZN5CGame25InitialiseCoreDataAfterRWEv
mov dword ptr ds:[gGameState], 6
call near ptr _RwD3D9GetCaps
mov eax, dword ptr [eax + 024h]
shr eax, 011h
and al, 1
mov byte ptr ds:[_anisotropySupported], al
jmp near ptr loc_748da3
loc_748c65:
cmp dword ptr ds:[_videoModeNotSelected], ebx
mov byte ptr ds:[unk_ba677b], 1
mov byte ptr ds:[unk_ba6831], 1
je short loc_748c90
mov eax, dword ptr ds:[GcurSelVM]
mov dword ptr ds:[unk_ba681c], eax
mov dword ptr ds:[unk_ba6820], eax
mov dword ptr ds:[_videoModeNotSelected], ebx
loc_748c90:
mov dword ptr ds:[gGameState], 7
call near ptr _ZN14CLoadingScreen16DoPCTitleFadeOutEv
jmp near ptr loc_748da3
loc_748ca4:
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx]
lea ecx, [esp + 068h]
push ecx
push eax
call dword ptr ds:[__imp__GetWindowPlacement@8]
cmp dword ptr [esp + 070h], 2
je short loc_748cca
push ebx
push 01Bh
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
loc_748cca:
cmp byte ptr ds:[unk_ba67a4], bl
mov al, byte ptr ds:[unk_ba67a8]
je short loc_748cdf
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_748da3
loc_748cdf:
db 03Ah,0C3h ; cmp al, bl
mov dword ptr ds:[gGameState], 8
je near ptr loc_748da3
loc_748cf1:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine16StartLoadingTuneEv
call near ptr _Z14InitialiseGamev
mov ecx, offset AudioEngine
mov dword ptr ds:[gGameState], 9
mov byte ptr ds:[unk_ba6831], bl
call near ptr _ZN12CAudioEngine21InitialisePostLoadingEv
jmp near ptr loc_748da3
loc_748d1f:
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
test eax, eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
jge short loc_748d36
fadd dword ptr ds:[unk_858c54]
loc_748d36:
fstp dword ptr [esp + 014h]
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
test eax, eax
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
jge short loc_748d51
fadd dword ptr ds:[unk_858c54]
loc_748d51:
fdivr dword ptr [esp + 014h]
mov eax, dword ptr ds:[unk_c920e8]
cmp eax, ebx
fstp dword ptr [esp + 014h]
je short loc_748da3
cmp byte ptr ds:[unk_ba6794], bl
jne short loc_748d81
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_748d81
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine17IsBeatInfoPresentEv
test al, al
je short loc_748d98
loc_748d81:
fild dword ptr ds:[unk_c1704c]
fdivr dword ptr ds:[unk_858c4c]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_748da3
loc_748d98:
push edi
push 01Ah
call near ptr _Z14RsEventHandler7RsEventPv
loc_748da0:
add esp, 8
loc_748da3:
cmp dword ptr ds:[unk_c920ec], ebx
jne short loc_748dc9
mov dword ptr ds:[unk_c920ec], edi
jmp short loc_748dc9
loc_748db3:
cmp dword ptr ds:[unk_c920ec], edi
jne short loc_748dc1
mov dword ptr ds:[unk_c920ec], ebx
loc_748dc1:
push 064h
call dword ptr ds:[__imp__Sleep@4]
loc_748dc9:
cmp dword ptr ds:[unk_c17050], ebx
db 0Fh,084h,06Ch,0FCh,0FFh,0FFh ; je 0x748a41
loc_748dd5:
mov ecx, offset FrontEndMenuManager
mov dword ptr ds:[unk_c920e8], ebx
call near ptr _ZN12CMenuManager14UnloadTexturesEv
cmp byte ptr ds:[unk_ba67a5], bl
je short loc_748e62
call near ptr _ZN6CCheat11ResetCheatsEv
call near ptr _ZN4CPad15StopPadsShakingEv
call near ptr _ZN6CTimer4StopEv
cmp byte ptr ds:[unk_ba67a8], bl
je short loc_748e16
call near ptr _ZN5CGame18ShutDownForRestartEv
call near ptr _ZN5CGame24InitialiseWhenRestartingEv
mov byte ptr ds:[unk_ba67a8], bl
jmp short loc_748e4d
loc_748e16:
cmp byte ptr [esp + 013h], bl
je short loc_748e39
call near ptr _ZN6CTimer4StopEv
mov al, byte ptr ds:[unk_ba67a6]
xor ecx, ecx
cmp al, 1
setne cl
lea ecx, [ecx + ecx*1 + 6]
mov dword ptr ds:[gGameState], ecx
jmp short loc_748e4d
loc_748e39:
call near ptr _ZN6CCheat11ResetCheatsEv
call near ptr _ZN5CGame18ShutDownForRestartEv
call near ptr _ZN6CTimer4StopEv
call near ptr _ZN5CGame24InitialiseWhenRestartingEv
loc_748e4d:
mov byte ptr [esp + 013h], bl
mov byte ptr ds:[unk_ba67a6], bl
mov byte ptr ds:[unk_ba67a5], bl
db 0E9h,08Eh,0FBh,0FFh,0FFh ; jmp 0x7489f0
loc_748e62:
cmp dword ptr ds:[gGameState], 9
jne short loc_748e70
call near ptr _ZN5CGame8ShutdownEv
loc_748e70:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine8ShutdownEv
call near ptr _FreeVideoModeList
push ebx
push 016h
call near ptr _Z14RsEventHandler7RsEventPv
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx]
add esp, 8
push eax
call dword ptr ds:[__imp__DestroyWindow@4]
push ebx
push 019h
call near ptr _Z14RsEventHandler7RsEventPv
mov ecx, dword ptr [esp + 020h]
push ecx
call near ptr _free
add esp, 0Ch
push edi
call dword ptr ds:[__imp__ShowCursor@4]
push 2
lea edx, [esp + 028h]
push edx
push 8
push 03Bh
call ebp
push 2
push ebx
push edi
push 056h
call ebp
push 2
push ebx
push edi
push 055h
call ebp
push 2
push ebx
push edi
push 011h
call ebp
call near ptr nullsub_58
push ebx
call dword ptr ds:[__imp__SetErrorMode@4]
mov eax, dword ptr [esp + 054h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 084h
ret 010h
nop
loc_748ef8:
dd offset loc_748aa8
dd offset loc_748af2
dd offset loc_748b17
dd offset loc_748bc9
dd offset loc_748b17
dd offset loc_748c0d
dd offset loc_748c65
dd offset loc_748ca4
dd offset loc_748cf1
dd offset loc_748d1f
.text ends
end

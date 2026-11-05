.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern CAudio__PauseAllSounds:near
extern FrontEndMenuManager:byte
extern _ForegroundApp:byte
extern _RwD3D9GetCurrentD3DDevice:near
extern _Z14RsEventHandler7RsEventPv:near
extern _Z22RsKeyboardEventHandler7RsEventPv:near
extern _ZN12CAudioEngine15ResumeAllSoundsEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr12SkipCutsceneEv:near
extern _ZN12CPostEffects21SetupBackBufferVertexEv:near
extern _ZN4CPad5ClearEbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CGame18InitAfterLostFocusEv:near
extern _ZN6CTimer11m_CodePauseE:byte
extern __ftol2:near
extern __imp__ClipCursor@4:byte
extern __imp__DefWindowProcA@16:byte
extern __imp__GetWindowPlacement@8:byte
extern __imp__OutputDebugStringA@4:byte
extern __imp__PostQuitMessage@4:byte
extern __imp__ReleaseCapture@0:byte
extern __imp__SendMessageA@16:byte
extern __imp__SetCapture@4:byte
extern __imp__SetCursor@4:byte
extern __imp__SetFocus@4:byte
extern __imp__SetTimer@16:byte
extern __imp__SetWindowPos@28:byte
extern __imp__ShowCursor@4:byte
extern _diRelease:near
extern _gammaTable:byte
extern _gtaTranslateKey:near
extern _gtaTranslateShiftKey:near
extern _savedGamma:byte
extern _sub_57C5E0:near
extern _videoPlayerEvent:near
extern _videoPlayerShow:near
extern _videoPlayerWaitState:near
extern aAboutToCheckCd:byte
extern aExitingGameAsA:byte
extern aFailedToPauseT:byte
extern aFailedToRunThe:byte
extern aGtaAudioDvdHas:byte
extern dontCreateVideoPlayer?:byte
extern dummy_4D95C0:near
extern dummy_4D95D0:near
extern gGameState:byte
extern mediaControl:byte
extern sub_4d95e0:near
extern unk_858c4c:byte
extern unk_ba67a0:byte
extern unk_ba6828:byte
extern unk_ba682c:byte
extern unk_c1704c:byte
extern unk_c17054:byte
extern unk_c920c8:byte
extern unk_c920e8:byte
extern unk_c9246c:byte
public _MainWndProc
public @@WM_SIZE
public loc_747f86
public loc_747f8c
public @@WM_ACTIVATE
public loc_747fe4
public loc_748004
public @@WM_DESTROY
public @@do_nothing
public @@WM_KILLFOCUS
public @@WM_SETFOCUS
public loc_748077
public loc_7480a5
public loc_7480b7
public loc_7480d6
public loc_748117
public loc_748122
public loc_74814d
public loc_748166
public loc_74817e
public loc_7481b1
public @@WM_SETCURSOR
public @@WM_KEYDOWN
public loc_74820c
public @@WM_KEYUP
public loc_748256
public loc_74826a
public loc_748276
public @@WM_SIZING
public loc_7482c3
public @@WM_LBUTTONDOWN
public @@WM_MOUSEMOVE
public @@WM_LBUTTONUP
public loc_74834a
public loc_7483d7
public loc_7483f0
public loc_748411
public loc_74841a
public loc_74842a
public loc_748441
public loc_748446
public loc_748464
public loc_74847c
public loc_74848c
public loc_74849c
public loc_748584
public loc_74859c
.text segment byte public use32 'CODE'
_MainWndProc:
sub esp, 03Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 054h]
push esi
mov esi, dword ptr [esp + 050h]
cmp esi, 0113h
push edi
db 0Fh,087h,0ABh,03h,00h,00h ; ja 0x748276
db 0Fh,084h,077h,01h,00h,00h ; je 0x748048
cmp esi, 01Ch
db 0Fh,087h,0D7h,02h,00h,00h ; ja 0x7481b1
db 0Fh,084h,097h,01h,00h,00h ; je 0x748077
lea eax, [esi - 2]
cmp eax, 0Eh
db 0Fh,087h,05Ah,05h,00h,00h ; ja 0x748446
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x74847c]
dd offset loc_74847c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x748464]
dd offset loc_748464
@@WM_SIZE:
mov eax, dword ptr [esp + 05Ch]
mov edx, dword ptr ds:[unk_c920e8]
movzx esi, ax
xor ebx, ebx
shr eax, 010h
cmp edx, ebx
mov ecx, esi
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ecx
mov edi, eax
mov dword ptr [esp + 01Ch], eax
je short loc_747f8c
cmp eax, ebx
jle short loc_747f8c
cmp ecx, ebx
jle short loc_747f8c
lea ecx, [esp + 010h]
push ecx
push ebx
call near ptr _Z14RsEventHandler7RsEventPv
mov eax, dword ptr [esp + 020h]
add esp, 8
cmp eax, esi
je short loc_747f86
cmp dword ptr [esp + 01Ch], edi
je short loc_747f86
mov dword ptr ds:[unk_c9246c], 1
call dword ptr ds:[__imp__ReleaseCapture@0]
mov esi, dword ptr [esp + 050h]
lea edx, [esp + 020h]
push edx
push esi
call dword ptr ds:[__imp__GetWindowPlacement@8]
cmp dword ptr [esp + 028h], 3
jne short loc_747f8c
push ebx
push ebx
push 047h
push esi
call dword ptr ds:[__imp__SendMessageA@16]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
loc_747f86:
mov dword ptr ds:[unk_c9246c], ebx
loc_747f8c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_ACTIVATE:
cmp word ptr [esp + 058h], 0
mov ecx, offset AudioEngine
jne short loc_747fe4
call near ptr CAudio__PauseAllSounds
fild dword ptr ds:[unk_c1704c]
mov dword ptr ds:[_ForegroundApp], 0
push 0
fdivr dword ptr ds:[unk_858c4c]
call near ptr __ftol2
push eax
mov eax, dword ptr [esp + 058h]
mov ebx, 1
push ebx
push eax
call dword ptr ds:[__imp__SetTimer@16]
push 0
push 026h
call near ptr _Z14RsEventHandler7RsEventPv
jmp short loc_748004
loc_747fe4:
call near ptr _ZN12CAudioEngine15ResumeAllSoundsEv
push 0
call dword ptr ds:[__imp__ShowCursor@4]
mov ebx, 1
push ebx
push 026h
call near ptr _Z14RsEventHandler7RsEventPv
mov dword ptr ds:[_ForegroundApp], ebx
loc_748004:
add esp, 8
push ebx
push 0
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
push ebx
push 0
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
db 0E9h,013h,04h,00h,00h ; jmp 0x748446
@@WM_DESTROY:
push 0
call dword ptr ds:[__imp__ClipCursor@4]
call near ptr _diRelease
push 0
call dword ptr ds:[__imp__PostQuitMessage@4]
@@do_nothing:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_KILLFOCUS:
mov dword ptr ds:[_ForegroundApp], 0
db 0E9h,0E3h,03h,00h,00h ; jmp 0x748446
@@WM_SETFOCUS:
call near ptr _ZN5CGame18InitAfterLostFocusEv
mov dword ptr ds:[_ForegroundApp], 1
db 0E9h,0CFh,03h,00h,00h ; jmp 0x748446
loc_748077:
mov al, byte ptr ds:[unk_c920c8]
test al, al
mov esi, dword ptr [esp + 058h]
mov ebx, 1
je short loc_7480b7
call near ptr _RwD3D9GetCurrentD3DDevice
test esi, esi
jne short loc_7480a5
test eax, eax
je short loc_7480b7
mov ecx, dword ptr [eax]
push offset _savedGamma
push ebx
push esi
push eax
call dword ptr [ecx + 054h]
jmp short loc_7480b7
loc_7480a5:
test eax, eax
je short loc_7480b7
mov edx, dword ptr [eax]
push offset _gammaTable
push ebx
push 0
push eax
call dword ptr [edx + 054h]
loc_7480b7:
mov eax, dword ptr ds:[gGameState]
sub eax, 0
je near ptr loc_748166
mov edi, 2
sub eax, edi
je short loc_7480d6
sub eax, edi
jne near ptr loc_74817e
loc_7480d6:
mov eax, dword ptr ds:[mediaControl]
mov ecx, dword ptr [eax]
lea edx, [esp + 05Ch]
push edx
push 0Ah
push eax
call dword ptr [ecx + 028h]
test si, si
jne short loc_748122
cmp dword ptr [esp + 05Ch], edi
jne near ptr loc_74817e
mov eax, dword ptr ds:[mediaControl]
test eax, eax
je short loc_74817e
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 020h]
test eax, eax
je short loc_748117
push offset aFailedToPauseT
call dword ptr ds:[__imp__OutputDebugStringA@4]
jmp short loc_74817e
loc_748117:
push ebx
call near ptr _videoPlayerWaitState
add esp, 4
jmp short loc_74817e
loc_748122:
call near ptr _videoPlayerShow
cmp dword ptr [esp + 05Ch], edi
je short loc_74817e
mov eax, dword ptr ds:[mediaControl]
test eax, eax
je short loc_74817e
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 01Ch]
test eax, eax
je short loc_74814d
push offset aFailedToRunThe
call dword ptr ds:[__imp__OutputDebugStringA@4]
jmp short loc_74817e
loc_74814d:
push edi
call near ptr _videoPlayerWaitState
mov eax, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [eax]
add esp, 4
push ecx
call dword ptr ds:[__imp__SetFocus@4]
jmp short loc_74817e
loc_748166:
test si, si
jne short loc_74817e
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_74817e
mov dword ptr ds:[dontCreateVideoPlayer?], ebx
loc_74817e:
push ebx
push 0
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
push ebx
push 0
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad5ClearEbb
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
loc_7481b1:
lea eax, [esi - 020h]
cmp eax, 0E5h
db 0Fh,087h,087h,02h,00h,00h ; ja 0x748446
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x74849c]
dd offset loc_74849c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x74848c]
dd offset loc_74848c
@@WM_SETCURSOR:
push 0
call dword ptr ds:[__imp__ShowCursor@4]
push 0
call dword ptr ds:[__imp__SetCursor@4]
db 0E9h,064h,02h,00h,00h ; jmp 0x748446
@@WM_KEYDOWN:
mov esi, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 05Ch]
push esi
push ecx
lea edx, [esp + 064h]
push edx
call near ptr _gtaTranslateKey
add esp, 0Ch
test al, al
je short loc_74820c
lea eax, [esp + 05Ch]
push eax
push 01Ch
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_74820c:
cmp esi, 010h
jne short loc_74826a
lea ecx, [esp + 05Ch]
push 1
push ecx
call near ptr _gtaTranslateShiftKey
add esp, 8
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_KEYUP:
mov esi, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 05Ch]
push esi
push edx
lea eax, [esp + 064h]
push eax
call near ptr _gtaTranslateKey
add esp, 0Ch
test al, al
je short loc_748256
lea ecx, [esp + 05Ch]
push ecx
push 01Dh
call near ptr _Z22RsKeyboardEventHandler7RsEventPv
add esp, 8
loc_748256:
cmp esi, 010h
jne short loc_74826a
lea edx, [esp + 05Ch]
push 0
push edx
call near ptr _gtaTranslateShiftKey
add esp, 8
loc_74826a:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
loc_748276:
cmp esi, 0219h
db 0Fh,087h,0A8h,01h,00h,00h ; ja 0x74842a
db 0Fh,084h,0C2h,00h,00h,00h ; je 0x74834a
lea eax, [esi - 0200h]
cmp eax, 014h
db 0Fh,087h,0AFh,01h,00h,00h ; ja 0x748446
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x74859c]
dd offset loc_74859c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x748584]
dd offset loc_748584
@@WM_SIZING:
mov eax, dword ptr ds:[unk_c920e8]
test eax, eax
je short loc_7482c3
cmp dword ptr ds:[gGameState], 9
jne short loc_7482c3
push 1
push 01Ah
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
loc_7482c3:
mov eax, dword ptr [esp + 05Ch]
mov ecx, dword ptr [eax + 0Ch]
mov edi, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov esi, dword ptr [eax]
push 2
sub ecx, edi
push ecx
mov ecx, dword ptr [esp + 058h]
sub edx, esi
push edx
push 0
push 0
push 0
push ecx
call dword ptr ds:[__imp__SetWindowPos@28]
call near ptr _ZN12CPostEffects21SetupBackBufferVertexEv
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_LBUTTONDOWN:
mov edx, dword ptr [esp + 050h]
push edx
call dword ptr ds:[__imp__SetCapture@4]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_MOUSEMOVE:
mov eax, dword ptr [esp + 05Ch]
movsx ecx, ax
pop edi
shr eax, 010h
movsx edx, ax
pop esi
pop ebp
mov dword ptr ds:[unk_ba6828], ecx
mov dword ptr ds:[unk_ba682c], edx
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
@@WM_LBUTTONUP:
call dword ptr ds:[__imp__ReleaseCapture@0]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 03Ch
ret 010h
loc_74834a:
cmp dword ptr [esp + 058h], 08004h
jne near ptr loc_748446
cmp dword ptr [ebp + 4], 2
jne near ptr loc_748446
mov al, byte ptr ds:[AEAudioHardware]
test al, al
je near ptr loc_748446
mov ecx, offset AEAudioHardware
call near ptr dummy_4D95C0
test al, al
je near ptr loc_748446
mov al, byte ptr [ebp + 010h]
mov ebx, 1
db 084h,0C3h ; test bl, al
je near ptr loc_748446
mov ecx, offset AEAudioHardware
call near ptr dummy_4D95D0
cmp al, 041h
jb near ptr loc_748446
xor ecx, ecx
mov cl, al
mov eax, ebx
sub ecx, 041h
shl eax, cl
test dword ptr [ebp + 0Ch], eax
je near ptr loc_748446
mov edi, dword ptr ds:[__imp__OutputDebugStringA@4]
push offset aAboutToCheckCd
call edi
cmp byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE], bl
mov byte ptr ds:[_ZN6CTimer11m_CodePauseE], bl
jne short loc_7483d7
call near ptr _ZN12CCutsceneMgr12SkipCutsceneEv
loc_7483d7:
mov ecx, offset FrontEndMenuManager
call near ptr _sub_57C5E0
mov al, byte ptr ds:[unk_ba67a0]
test al, al
jne short loc_748411
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_7483f0:
mov ecx, offset AEAudioHardware
call near ptr sub_4d95e0
test al, al
jne short loc_74841a
mov ecx, offset FrontEndMenuManager
call near ptr _sub_57C5E0
mov al, byte ptr ds:[unk_ba67a0]
test al, al
je short loc_7483f0
loc_748411:
push offset aExitingGameAsA
call edi
jmp short loc_748446
loc_74841a:
push offset aGtaAudioDvdHas
call edi
mov byte ptr ds:[_ZN6CTimer11m_CodePauseE], 0
jmp short loc_748446
loc_74842a:
cmp esi, 040Dh
jne short loc_748446
mov eax, dword ptr ds:[gGameState]
cmp eax, 4
je short loc_748441
cmp eax, 2
jne short loc_748446
loc_748441:
call near ptr _videoPlayerEvent
loc_748446:
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 050h]
push ebp
push ecx
push esi
push edx
call dword ptr ds:[__imp__DefWindowProcA@16]
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret 010h
mov edi, edi
loc_748464:
dd offset @@WM_DESTROY
dd offset @@WM_SIZE
dd offset @@WM_ACTIVATE
dd offset @@WM_SETFOCUS
dd offset @@WM_KILLFOCUS
dd offset loc_748446
loc_74847c:
db 00h,05h,05h,01h,02h,03h,04h,05h,05h,05h,05h,05h,05h,05h,00h,090h
loc_74848c:
dd offset @@WM_SETCURSOR
dd offset @@WM_KEYDOWN
dd offset @@WM_KEYUP
dd offset loc_748446
loc_74849c:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 01h,02h,03h,03h,01h,02h,08Bh,0FFh
loc_748584:
dd offset @@WM_MOUSEMOVE
dd offset @@WM_LBUTTONDOWN
dd offset @@WM_LBUTTONUP
dd offset @@do_nothing
dd offset @@WM_SIZING
dd offset loc_748446
loc_74859c:
db 00h,01h,02h,05h,01h,02h,05h,01h,02h,05h,03h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,04h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end

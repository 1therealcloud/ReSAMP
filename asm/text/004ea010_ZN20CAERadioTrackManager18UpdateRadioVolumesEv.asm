.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AudioEngine:byte
extern CAudio__isWavEnded:near
extern CVector__Magnitude:near
extern _ZN12CAudioEngine21IsAmbienceRadioActiveEv:near
extern _ZN16CAEAudioHardware16SetChannelVolumeEstfh:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer21GetIsSlowMotionActiveEv:near
extern dummy_4D9570:near
extern dummy_4D9580:near
extern fZero:byte
extern g_blendDist_:byte
extern sub_5072d0:near
extern sub_5072e0:near
extern unk_858b48:byte
extern unk_858b90:byte
extern unk_858ca0:byte
extern unk_858ce8:byte
extern unk_85904c:byte
extern unk_85eed4:byte
extern unk_b613e4:byte
extern unk_b6f065:byte
public _ZN20CAERadioTrackManager18UpdateRadioVolumesEv
public loc_4ea030
public loc_4ea03b
public loc_4ea051
public loc_4ea067
public loc_4ea0b0
public loc_4ea10c
public loc_4ea146
public loc_4ea14c
public loc_4ea156
public loc_4ea157
public loc_4ea173
public loc_4ea1ab
public loc_4ea216
public loc_4ea21c
public loc_4ea235
public loc_4ea23f
public loc_4ea243
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager18UpdateRadioVolumesEv:
sub esp, 010h
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
push edi
mov edi, ecx
mov dword ptr [esp + 4], 0C0800000h
jne short loc_4ea030
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
je short loc_4ea03b
loc_4ea030:
mov al, byte ptr [edi + 3]
test al, al
jne near ptr loc_4ea173
loc_4ea03b:
call near ptr _ZN6CTimer21GetIsSlowMotionActiveEv
test al, al
je short loc_4ea051
mov dword ptr [esp + 4], 0C2C80000h
jmp near ptr loc_4ea157
loc_4ea051:
mov al, byte ptr ds:[unk_b6f065]
test al, al
je short loc_4ea067
mov dword ptr [esp + 4], 0C1800000h
jmp near ptr loc_4ea157
loc_4ea067:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9570
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4ea157
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9580
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4ea157
mov al, byte ptr ds:[unk_b613e4]
test al, al
push esi
jne near ptr loc_4ea1ab
xor esi, esi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ea0b0:
push esi
mov ecx, offset AudioEngine
call near ptr CAudio__isWavEnded
test al, al
jne short loc_4ea10c
push esi
mov ecx, offset AudioEngine
call near ptr sub_5072d0
cmp eax, 0FFFFh
je short loc_4ea10c
push esi
mov ecx, offset AudioEngine
call near ptr sub_5072e0
test eax, eax
je near ptr loc_4ea1ab
push eax
lea eax, [esp + 010h]
push eax
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
lea ecx, [esp + 0Ch]
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b48]
fnstsw ax
test ah, 041h
jnp near ptr loc_4ea1ab
loc_4ea10c:
inc esi
cmp esi, 2
jl short loc_4ea0b0
fld dword ptr [edi + 080h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4ea156
fld dword ptr [edi + 084h]
fadd dword ptr [edi + 080h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4ea146
fstp st(0)
fld dword ptr ds:[fZero]
loc_4ea146:
fst dword ptr [edi + 080h]
loc_4ea14c:
fsub dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 8]
loc_4ea156:
pop esi
loc_4ea157:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine21IsAmbienceRadioActiveEv
test al, al
je short loc_4ea173
fld dword ptr [esp + 4]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 4]
loc_4ea173:
mov al, byte ptr [edi + 4]
test al, al
je near ptr loc_4ea243
movsx eax, byte ptr [edi + 0EAh]
sub eax, 0
je near ptr loc_4ea243
dec eax
je near ptr loc_4ea235
dec eax
jne near ptr loc_4ea243
fld dword ptr [esp + 4]
fadd dword ptr ds:[unk_858ce8]
jmp near ptr loc_4ea23f
loc_4ea1ab:
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9570
fstp dword ptr [esp + 8]
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9580
fdivr dword ptr [esp + 8]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fsub dword ptr ds:[unk_85eed4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4ea216
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9570
fstp dword ptr [esp + 8]
mov ecx, offset AEAudioHardware
call near ptr dummy_4D9580
fdivr dword ptr [esp + 8]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
fsub dword ptr ds:[unk_85eed4]
jmp short loc_4ea21c
loc_4ea216:
fld dword ptr ds:[fZero]
loc_4ea21c:
fst dword ptr [edi + 080h]
fld dword ptr ds:[unk_85904c]
fmul st(0), st(1)
fstp dword ptr [edi + 084h]
jmp near ptr loc_4ea14c
loc_4ea235:
fld dword ptr [esp + 4]
fsub dword ptr ds:[unk_858ca0]
loc_4ea23f:
fstp dword ptr [esp + 4]
loc_4ea243:
mov ecx, dword ptr [esp + 4]
xor edx, edx
mov dx, word ptr [edi + 064h]
push 0
push ecx
push 0
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
pop edi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

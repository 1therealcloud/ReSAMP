.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _CGamma__setGamma:near
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN12CMenuManager12SaveSettingsEv:near
extern _ZN7CCamera20m_fMouseAccelHorzntlE:byte
extern _ZN9CRenderer15ms_lodDistScaleE:byte
extern __ftol2:near
extern gamma:byte
extern unk_859bb4:byte
extern unk_863a44:byte
extern unk_863e0c:byte
extern unk_8651a8:byte
extern unk_86524c:byte
extern unk_865250:byte
extern unk_865254:byte
extern unk_865258:byte
extern unk_8ce012:byte
extern unk_ba672c:byte
public _ZN12CMenuManager19CheckSliderMovementEa
public loc_573478
public loc_5734c0
public loc_5734f1
public loc_573508
public loc_57350b
public loc_57351a
public loc_573533
public loc_573548
public loc_57354b
public loc_57355a
public loc_573573
public loc_573586
public loc_57358c
public loc_5735a6
public loc_5735bd
public loc_5735d1
public loc_573615
public loc_573634
public loc_57363b
public loc_573640
public loc_573658
.text segment byte public use32 'CODE'
_ZN12CMenuManager19CheckSliderMovementEa:
push esi
mov esi, ecx
movsx ecx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul ecx, ecx, 0E2h
lea edx, [eax + eax*8]
movzx eax, byte ptr [ecx + edx*2 + unk_8ce012]
add eax, -01Bh
cmp eax, 023h
db 0Fh,087h,0D1h,01h,00h,00h ; ja 0x57363b
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x573658]
dd offset loc_573658
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x573640]
dd offset loc_573640
loc_573478:
movsx ecx, byte ptr [esp + 8]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_865258]
fiadd dword ptr [esi + 03Ch]
call near ptr __ftol2
xor edx, edx
test eax, eax
setl dl
mov dword ptr [esi + 03Ch], eax
dec edx
and eax, edx
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
mov dword ptr [esi + 03Ch], eax
fcom dword ptr ds:[unk_865254]
fnstsw ax
test ah, 5
jnp short loc_5734c0
fstp st(0)
fld dword ptr ds:[unk_865254]
loc_5734c0:
call near ptr __ftol2
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push 0
push ecx
mov ecx, offset gamma
fmul dword ptr ds:[unk_863a44]
mov dword ptr [esi + 03Ch], eax
fstp dword ptr [esp]
call near ptr _CGamma__setGamma
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop esi
ret 4
loc_5734f1:
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esi + 050h]
shl al, 2
add cl, al
mov byte ptr [esi + 050h], cl
mov al, cl
jns short loc_573508
xor eax, eax
jmp short loc_57350b
loc_573508:
movsx eax, al
loc_57350b:
mov byte ptr [esi + 050h], al
cmp al, 040h
movsx eax, al
jl short loc_57351a
mov eax, 040h
loc_57351a:
push eax
mov ecx, offset AudioEngine
mov byte ptr [esi + 050h], al
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop esi
ret 4
loc_573533:
mov cl, byte ptr [esp + 8]
mov al, byte ptr [esi + 04Fh]
shl cl, 2
add al, cl
mov byte ptr [esi + 04Fh], al
jns short loc_573548
xor eax, eax
jmp short loc_57354b
loc_573548:
movsx eax, al
loc_57354b:
mov byte ptr [esi + 04Fh], al
cmp al, 040h
movsx eax, al
jl short loc_57355a
mov eax, 040h
loc_57355a:
push eax
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Fh], al
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop esi
ret 4
loc_573573:
mov al, byte ptr [esp + 8]
fld dword ptr [esi + 040h]
test al, al
jle short loc_573586
fadd dword ptr ds:[unk_865250]
jmp short loc_57358c
loc_573586:
fsub dword ptr ds:[unk_865250]
loc_57358c:
fstp dword ptr [esi + 040h]
fld dword ptr [esi + 040h]
fcomp dword ptr ds:[unk_859bb4]
fnstsw ax
test ah, 041h
jne short loc_5735a6
mov dword ptr [esi + 040h], 03FE66666h
loc_5735a6:
fld dword ptr [esi + 040h]
fcomp dword ptr ds:[unk_86524c]
fnstsw ax
test ah, 5
jp short loc_5735bd
mov dword ptr [esi + 040h], 03F6CCCCDh
loc_5735bd:
mov edx, dword ptr [esi + 040h]
mov ecx, esi
mov dword ptr ds:[_ZN9CRenderer15ms_lodDistScaleE], edx
call near ptr _ZN12CMenuManager12SaveSettingsEv
pop esi
ret 4
loc_5735d1:
movsx eax, byte ptr [esp + 8]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_8651a8]
fmul dword ptr ds:[unk_863e0c]
fadd dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE]
fstp dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE]
fld dword ptr ds:[unk_ba672c]
fcomp dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE]
fnstsw ax
test ah, 041h
jne short loc_573615
mov ecx, dword ptr ds:[unk_ba672c]
mov dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE], ecx
loc_573615:
fld dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE]
fcomp dword ptr ds:[unk_8651a8]
fnstsw ax
test ah, 5
jnp short loc_573634
mov edx, dword ptr ds:[unk_8651a8]
mov dword ptr ds:[_ZN7CCamera20m_fMouseAccelHorzntlE], edx
loc_573634:
mov ecx, esi
call near ptr _ZN12CMenuManager12SaveSettingsEv
loc_57363b:
pop esi
ret 4
nop
loc_573640:
dd offset loc_573478
dd offset loc_5734f1
dd offset loc_573533
dd offset loc_573573
dd offset loc_5735d1
dd offset loc_57363b
loc_573658:
db 00h,01h,02h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h,05h
db 05h,05h,03h,04h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z7RsTimerv:near
extern _ZN12CAudioEngine18ServiceLoadingTuneEf:near
extern _ZN14CLoadingScreen11StartFadingEv:near
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen11m_PauseTimeE:byte
extern _ZN14CLoadingScreen14m_bLegalScreenE:byte
extern _ZN14CLoadingScreen15m_PercentLoadedE:byte
extern _ZN14CLoadingScreen15m_StartFadeTimeE:byte
extern _ZN14CLoadingScreen16m_bReadyToDeleteE:byte
extern _ZN14CLoadingScreen17DisplayNextSplashEv:near
extern _ZN14CLoadingScreen17m_TimeBarAppearedE:byte
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE:byte
extern _ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
extern __ftol2:near
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858628:byte
extern unk_858c54:byte
extern unk_858ca0:byte
extern unk_858cc8:byte
extern unk_858cdc:byte
extern unk_858cf0:byte
extern unk_859a3c:byte
extern unk_859b4c:byte
extern unk_863204:byte
extern unk_bab334:byte
extern unk_bab33c:byte
public _ZN14CLoadingScreen6UpdateEv
public loc_59060b
public loc_590654
public loc_590683
public loc_5906a8
public loc_5906c1
public loc_5906c6
public loc_590700
public loc_59070c
public loc_590723
public loc_590754
public loc_59075c
public loc_5907a9
public loc_5907b7
public loc_5907ca
public loc_5907cc
public loc_5907d1
public loc_590808
public loc_59083d
public loc_590854
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen6UpdateEv:
push ecx
fld dword ptr ds:[_ZN14CLoadingScreen17m_TimeBarAppearedE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_590654
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_59060b
fadd dword ptr ds:[unk_858c54]
loc_59060b:
fmul dword ptr ds:[unk_858cdc]
fsub dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fsub dword ptr ds:[_ZN14CLoadingScreen17m_TimeBarAppearedE]
fmul dword ptr ds:[unk_858628]
fld dword ptr ds:[_ZN14CLoadingScreen17m_TimeBarAppearedE]
fsub dword ptr ds:[unk_bab334]
fsubr dword ptr ds:[unk_863204]
fdivp st(1), st(0)
fst dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne short loc_590654
mov dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE], 042C80000h
loc_590654:
mov al, byte ptr ds:[_ZN14CLoadingScreen16m_bReadyToDeleteE]
push ebx
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_590700
cmp byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE], bl
je short loc_5906a8
call near ptr _Z7RsTimerv
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_590683
fadd dword ptr ds:[unk_858c54]
loc_590683:
fmul dword ptr ds:[unk_858cdc]
fld dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fsubr st(0), st(1)
fsub dword ptr ds:[unk_bab334]
fcomp dword ptr ds:[unk_859b4c]
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5906c6
jmp short loc_5906c1
loc_5906a8:
fild dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
fmul dword ptr ds:[unk_858cf0]
fcomp dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
fnstsw ax
test ah, 5
jp short loc_5906c6
loc_5906c1:
call near ptr _ZN14CLoadingScreen17DisplayNextSplashEv
loc_5906c6:
cmp byte ptr ds:[unk_bab33c], bl
je short loc_590700
cmp byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
jne short loc_59070c
fld dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 1
jne near ptr loc_5907ca
mov byte ptr ds:[_ZN14CLoadingScreen16m_bReadyToDeleteE], 1
mov byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], 1
call near ptr _ZN14CLoadingScreen11StartFadingEv
loc_590700:
cmp byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
je near ptr loc_5907ca
loc_59070c:
call near ptr _Z7RsTimerv
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_590723
fadd dword ptr ds:[unk_858c54]
loc_590723:
fmul dword ptr ds:[unk_858cdc]
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
cmp eax, ebx
fsub dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fsub dword ptr ds:[_ZN14CLoadingScreen15m_StartFadeTimeE]
fld dword ptr ds:[unk_858ca0]
jl short loc_59075c
cmp byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE], bl
jne short loc_590754
cmp byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], bl
je short loc_59075c
loc_590754:
fstp st(0)
fld dword ptr ds:[unk_858cc8]
loc_59075c:
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5907b7
mov cl, byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE]
fstp st(0)
or al, 0FFh
fstp st(0)
db 03Ah,0CBh ; cmp cl, bl
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], bl
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], al
je short loc_5907a9
cmp byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], bl
je short loc_5907a9
mov byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], bl
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], 1
mov byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE], bl
call near ptr _ZN14CLoadingScreen17DisplayNextSplashEv
mov al, byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE]
jmp short loc_5907d1
loc_5907a9:
mov byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], bl
mov byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], bl
jmp short loc_5907d1
loc_5907b7:
fxch st(1)
fdiv st(0), st(1)
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
fstp st(0)
jmp short loc_5907cc
loc_5907ca:
or al, 0FFh
loc_5907cc:
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], al
loc_5907d1:
cmp byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE], bl
jne short loc_590854
cmp byte ptr ds:[_ZN14CLoadingScreen28m_bFadeInNextSplashFromBlackE], bl
je short loc_590808
movzx eax, al
mov dword ptr [esp + 4], eax
mov ecx, offset AudioEngine
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
push edx
call near ptr _ZN12CAudioEngine18ServiceLoadingTuneEf
pop ebx
pop ecx
ret
loc_590808:
cmp byte ptr ds:[_ZN14CLoadingScreen27m_bFadeOutCurrSplashToBlackE], bl
je short loc_59083d
movzx ecx, al
mov dword ptr [esp + 4], ecx
mov ecx, offset AudioEngine
fild dword ptr [esp + 4]
fsubr dword ptr ds:[sniperZoomValue]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
push edx
call near ptr _ZN12CAudioEngine18ServiceLoadingTuneEf
pop ebx
pop ecx
ret
loc_59083d:
mov dword ptr [esp + 4], 03F800000h
mov edx, dword ptr [esp + 4]
push edx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine18ServiceLoadingTuneEf
loc_590854:
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
extern _ZN14CLoadingScreen11m_FadeAlphaE:byte
extern _ZN14CLoadingScreen11m_PauseTimeE:byte
extern _ZN14CLoadingScreen15m_StartFadeTimeE:byte
extern _ZN14CLoadingScreen9m_bFadingE:byte
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN14CLoadingScreen11StartFadingEv
public loc_590556
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen11StartFadingEv:
push ecx
mov byte ptr ds:[_ZN14CLoadingScreen9m_bFadingE], 1
mov byte ptr ds:[_ZN14CLoadingScreen11m_FadeAlphaE], 0
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_590556
fadd dword ptr ds:[unk_858c54]
loc_590556:
fmul dword ptr ds:[unk_858cdc]
fsub dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fstp dword ptr ds:[_ZN14CLoadingScreen15m_StartFadeTimeE]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

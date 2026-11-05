.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
extern _ZN14CLoadingScreen11m_PauseTimeE:byte
extern _ZN14CLoadingScreen14m_bWantToPauseE:byte
extern _ZN14CLoadingScreen18m_ClockTimeOnPauseE:byte
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern _ZN14CLoadingScreen9m_bPausedE:byte
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN14CLoadingScreen8ContinueEv
public loc_590356
public loc_59036e
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen8ContinueEv:
push ecx
mov cl, byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE]
xor al, al
db 03Ah,0C8h ; cmp cl, al
je short loc_59036e
mov byte ptr ds:[_ZN14CLoadingScreen9m_bPausedE], al
cmp byte ptr ds:[_ZN14CLoadingScreen14m_bWantToPauseE], al
je short loc_59036e
mov byte ptr ds:[_ZN14CLoadingScreen14m_bWantToPauseE], al
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_590356
fadd dword ptr ds:[unk_858c54]
loc_590356:
fmul dword ptr ds:[unk_858cdc]
fsub dword ptr ds:[_ZN14CLoadingScreen18m_ClockTimeOnPauseE]
fadd dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fstp dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
loc_59036e:
pop ecx
ret
.text ends
end

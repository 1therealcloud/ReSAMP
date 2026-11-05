.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
extern _ZN14CLoadingScreen12LoadSplashesEhh:near
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen21m_timeSinceLastScreenE:byte
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN14CLoadingScreen4InitEbb
public loc_5902ce
public loc_5902ef
public loc_590302
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen4InitEbb:
push ecx
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE]
test al, al
jne short loc_590302
mov al, byte ptr [esp + 0Ch]
test al, al
jne short loc_5902ce
push 0
push 0
call near ptr _ZN14CLoadingScreen12LoadSplashesEhh
add esp, 8
loc_5902ce:
mov dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE], 0FFFFFFFFh
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_5902ef
fadd dword ptr ds:[unk_858c54]
loc_5902ef:
fmul dword ptr ds:[unk_858cdc]
mov byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE], 1
fstp dword ptr ds:[_ZN14CLoadingScreen21m_timeSinceLastScreenE]
loc_590302:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

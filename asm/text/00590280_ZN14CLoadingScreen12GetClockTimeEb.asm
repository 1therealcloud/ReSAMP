.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
extern _ZN14CLoadingScreen11m_PauseTimeE:byte
extern unk_858c54:byte
extern unk_858cdc:byte
public _ZN14CLoadingScreen12GetClockTimeEb
public loc_590298
public loc_5902ac
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen12GetClockTimeEb:
push ecx
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_590298
fadd dword ptr ds:[unk_858c54]
loc_590298:
fmul dword ptr ds:[unk_858cdc]
mov al, byte ptr [esp + 8]
test al, al
jne short loc_5902ac
fsub dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
loc_5902ac:
pop ecx
ret
db 090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
extern _ZN14CLoadingScreen15DisplayPCScreenEv:near
extern _ZN14CLoadingScreen15m_PercentLoadedE:byte
extern _ZN14CLoadingScreen16DoPCScreenChangeEjj:near
extern _ZN14CLoadingScreen17m_numChunksLoadedE:byte
extern _ZN14CLoadingScreen21m_currDisplayedSplashE:byte
extern _ZN14CLoadingScreen21m_timeSinceLastScreenE:byte
extern _ZN14CLoadingScreen9m_bActiveE:byte
extern unk_858628:byte
extern unk_858c54:byte
extern unk_858c80:byte
extern unk_858cdc:byte
extern unk_859b4c:byte
extern unk_8d0944:byte
public _ZN14CLoadingScreen14NewChunkLoadedEv
public loc_590d45
public loc_590d5c
public loc_590d84
public loc_590d86
public loc_590d9c
public loc_590da4
public loc_590db1
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen14NewChunkLoadedEv:
push ecx
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE]
test al, al
je short loc_590d84
mov eax, dword ptr ds:[_ZN14CLoadingScreen17m_numChunksLoadedE]
mov ecx, dword ptr ds:[unk_8d0944]
inc eax
cmp ecx, -1
mov dword ptr ds:[_ZN14CLoadingScreen17m_numChunksLoadedE], eax
je short loc_590d45
sub eax, ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov eax, 08Ch
sub eax, ecx
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_858628]
db 0DAh,074h,024h,00h ; fidiv dword ptr [esp]
fstp dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
loc_590d45:
call near ptr _Z7RsTimerv
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_590d5c
fadd dword ptr ds:[unk_858c54]
loc_590d5c:
fmul dword ptr ds:[unk_858cdc]
mov eax, dword ptr ds:[_ZN14CLoadingScreen17m_numChunksLoadedE]
cmp eax, 08Ch
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fsub dword ptr ds:[_ZN14CLoadingScreen21m_timeSinceLastScreenE]
jne short loc_590d86
push 1
fstp st(0)
call near ptr _ZN14CLoadingScreen16DoPCScreenChangeEjj
add esp, 4
loc_590d84:
pop ecx
ret
loc_590d86:
mov eax, dword ptr ds:[_ZN14CLoadingScreen21m_currDisplayedSplashE]
test eax, eax
jne short loc_590da4
fcomp dword ptr ds:[unk_859b4c]
fnstsw ax
test ah, 1
je short loc_590db1
loc_590d9c:
add esp, 4
jmp near ptr _ZN14CLoadingScreen15DisplayPCScreenEv
loc_590da4:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 1
jne short loc_590d9c
loc_590db1:
push 0
call near ptr _ZN14CLoadingScreen16DoPCScreenChangeEjj
mov eax, dword ptr ds:[unk_8d0944]
mov ecx, dword ptr [esp + 4]
add esp, 4
cmp eax, -1
mov dword ptr ds:[_ZN14CLoadingScreen21m_timeSinceLastScreenE], ecx
jne short loc_590d84
mov edx, dword ptr ds:[_ZN14CLoadingScreen17m_numChunksLoadedE]
mov dword ptr ds:[unk_8d0944], edx
pop ecx
ret
db 090h,090h,090h
.text ends
end

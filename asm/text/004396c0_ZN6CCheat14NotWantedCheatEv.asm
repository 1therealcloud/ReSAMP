.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CPlayerPed16CheatWantedLevelEi:near
extern unk_969171:byte
public _ZN6CCheat14NotWantedCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat14NotWantedCheatEv:
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed16CheatWantedLevelEi
mov al, byte ptr ds:[unk_969171]
test al, al
sete al
mov byte ptr ds:[unk_969171], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

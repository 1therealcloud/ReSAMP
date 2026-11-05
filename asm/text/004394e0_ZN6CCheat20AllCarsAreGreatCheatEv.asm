.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE:near
extern unk_96915f:byte
public _ZN6CCheat20AllCarsAreGreatCheatEv
public loc_439503
.text segment byte public use32 'CODE'
_ZN6CCheat20AllCarsAreGreatCheatEv:
mov dl, byte ptr ds:[unk_96915f]
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96915f], al
je short loc_439503
push 02Fh
call near ptr _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE
add esp, 4
jmp near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
loc_439503:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

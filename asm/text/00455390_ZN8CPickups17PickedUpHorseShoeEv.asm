.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN8CGarages14TriggerMessageEPcsts:near
extern __ftol2:near
extern aHo_all:byte
extern aHo_one:byte
extern unk_858c4c:byte
extern unk_b7ce50:byte
public _ZN8CPickups17PickedUpHorseShoeEv
public loc_45542f
.text segment byte public use32 'CODE'
_ZN8CPickups17PickedUpHorseShoeEv:
push ecx
push 03F800000h
push 0
push 0Dh
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push 03F800000h
push 0F1h
call near ptr _ZN6CStats13IncrementStatEtf
push 0F2h
call near ptr _ZN6CStats12GetStatValueEt
fdivr dword ptr ds:[unk_858c4c]
add esp, 8
fstp dword ptr [esp]
push 0E9h
call near ptr _ZN6CStats13IncrementStatEtf
mov ecx, dword ptr ds:[unk_b7ce50]
add ecx, 064h
push 0F1h
mov dword ptr ds:[unk_b7ce50], ecx
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 0Ch]
push 0F2h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 010h]
add esp, 010h
fnstsw ax
test ah, 044h
jp short loc_45542f
push -1
push 01388h
push -1
push offset aHo_all
call near ptr _ZN8CGarages14TriggerMessageEPcsts
mov eax, dword ptr ds:[unk_b7ce50]
add esp, 010h
add eax, 0186A0h
mov dword ptr ds:[unk_b7ce50], eax
pop ecx
ret
loc_45542f:
push 0F2h
call near ptr _ZN6CStats12GetStatValueEt
add esp, 4
call near ptr __ftol2
push eax
push 01388h
push 0F1h
call near ptr _ZN6CStats12GetStatValueEt
add esp, 4
call near ptr __ftol2
push eax
push offset aHo_one
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

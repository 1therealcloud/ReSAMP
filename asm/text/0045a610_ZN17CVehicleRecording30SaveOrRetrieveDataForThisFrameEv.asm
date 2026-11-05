.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEntity__updateRwMatrix:near
extern _Z44MarkSurroundingEntitiesForCollisionWithTrain7CVectorfP7CEntityb:near
extern _ZN17CVehicleRecording13PlaybackIndexE:byte
extern _ZN17CVehicleRecording13PlaybackSpeedE:byte
extern _ZN17CVehicleRecording15bPlaybackLoopedE:byte
extern _ZN17CVehicleRecording15bPlaybackPausedE:byte
extern _ZN17CVehicleRecording15pPlaybackBufferE:byte
extern _ZN17CVehicleRecording16bPlaybackGoingOnE:byte
extern _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb:near
extern _ZN17CVehicleRecording18PlaybackBufferSizeE:byte
extern _ZN17CVehicleRecording19PlaybackRunningTimeE:byte
extern _ZN17CVehicleRecording19pVehicleForPlaybackE:byte
extern _ZN17CVehicleRecording21InterpolateInfoForCarEP8CVehicleP22CVehicleStateEachFramef:near
extern _ZN17CVehicleRecording21StopPlaybackWithIndexEi:near
extern _ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle:near
extern _ZN17CVehicleRecording9bUseCarAIE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CPhysical12RemoveAndAddEv:near
extern _printf:near
extern aThatSAReallyBi:byte
extern sub_6f6cc0:near
extern unk_858b58:byte
extern unk_858c54:byte
extern unk_858c84:byte
public _ZN17CVehicleRecording30SaveOrRetrieveDataForThisFrameEv
public loc_45a630
public loc_45a68f
public loc_45a6b6
public loc_45a6d4
public loc_45a6ef
public loc_45a712
public loc_45a730
public loc_45a759
public loc_45a767
public loc_45a775
public loc_45a783
public loc_45a7ac
public loc_45a7ba
public loc_45a7e4
public loc_45a7f6
public loc_45a819
public loc_45a836
public loc_45a866
public loc_45a8aa
public loc_45a8ad
public loc_45a8d4
public loc_45a8da
public loc_45a8dd
public loc_45a8e7
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording30SaveOrRetrieveDataForThisFrameEv:
push ecx
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
push ebx
push ebp
push esi
push edi
je near ptr loc_45a8e7
xor ebp, ebp
xor ebx, ebx
jmp short loc_45a630
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_45a630:
mov al, byte ptr [ebx + _ZN17CVehicleRecording16bPlaybackGoingOnE]
test al, al
je near ptr loc_45a8dd
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
cmp eax, ebp
je near ptr loc_45a8d4
test dword ptr [eax + 040h], 020000000h
jne near ptr loc_45a8d4
mov al, byte ptr [ebx + _ZN17CVehicleRecording9bUseCarAIE]
test al, al
jne near ptr loc_45a8dd
mov al, byte ptr [ebx + _ZN17CVehicleRecording15bPlaybackPausedE]
test al, al
jne short loc_45a6ef
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE]
test eax, eax
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
jge short loc_45a68f
fadd dword ptr ds:[unk_858c54]
loc_45a68f:
fmul dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackSpeedE]
fmul dword ptr ds:[unk_858c84]
fcomp dword ptr ds:[unk_858b58]
fnstsw ax
test ah, 041h
jne short loc_45a6b6
push offset aThatSAReallyBi
call near ptr _printf
add esp, 4
loc_45a6b6:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr ds:[_ZN6CTimer33m_snPPPPreviousTimeInMillisecondsE]
test ecx, ecx
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
jge short loc_45a6d4
fadd dword ptr ds:[unk_858c54]
loc_45a6d4:
fmul dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackSpeedE]
fmul dword ptr ds:[unk_858c84]
fadd dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
fstp dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
loc_45a6ef:
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording15pPlaybackBufferE]
mov esi, dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE]
add esi, ecx
mov edx, dword ptr [esi + 020h]
fild dword ptr [esi + 020h]
test edx, edx
lea edi, [esi + 020h]
jge short loc_45a712
fadd dword ptr ds:[unk_858c54]
loc_45a712:
fcomp dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
fnstsw ax
test ah, 5
jp short loc_45a767
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
lea edx, [eax + ecx*1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_45a730:
cmp edi, edx
jae short loc_45a767
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE]
add eax, 020h
add edi, 020h
mov dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE], eax
fild dword ptr [edi]
mov eax, dword ptr [edi]
add esi, 020h
test eax, eax
jge short loc_45a759
fadd dword ptr ds:[unk_858c54]
loc_45a759:
fcomp dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
fnstsw ax
test ah, 5
jnp short loc_45a730
loc_45a767:
mov edx, dword ptr [esi]
fild dword ptr [esi]
test edx, edx
jge short loc_45a775
fadd dword ptr ds:[unk_858c54]
loc_45a775:
fcomp dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
fnstsw ax
test ah, 041h
jne short loc_45a7ba
loc_45a783:
cmp esi, ecx
jbe short loc_45a7ba
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE]
add eax, -020h
sub esi, 020h
mov dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE], eax
fild dword ptr [esi]
mov eax, dword ptr [esi]
sub edi, 020h
test eax, eax
jge short loc_45a7ac
fadd dword ptr ds:[unk_858c54]
loc_45a7ac:
fcomp dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
fnstsw ax
test ah, 041h
je short loc_45a783
loc_45a7ba:
mov edx, dword ptr [ebx*4 + _ZN17CVehicleRecording18PlaybackBufferSizeE]
add edx, ecx
cmp edi, edx
jb short loc_45a7f6
mov al, byte ptr [ebx + _ZN17CVehicleRecording15bPlaybackLoopedE]
test al, al
je short loc_45a7e4
mov dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE], ebp
mov dword ptr [ebx*4 + _ZN17CVehicleRecording13PlaybackIndexE], ebp
jmp near ptr loc_45a8dd
loc_45a7e4:
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
push eax
call near ptr _ZN17CVehicleRecording23StopPlaybackRecordedCarEP8CVehicle
jmp near ptr loc_45a8da
loc_45a7f6:
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
push ebp
push esi
push ecx
call near ptr _ZN17CVehicleRecording17RestoreInfoForCarEP8CVehicleP22CVehicleStateEachFrameb
mov esi, dword ptr [esi]
test esi, esi
mov dword ptr [esp + 01Ch], esi
fild dword ptr [esp + 01Ch]
jge short loc_45a819
fadd dword ptr ds:[unk_858c54]
loc_45a819:
mov edx, dword ptr [edi]
fsubr dword ptr [ebx*4 + _ZN17CVehicleRecording19PlaybackRunningTimeE]
sub edx, esi
test edx, edx
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
jge short loc_45a836
fadd dword ptr ds:[unk_858c54]
loc_45a836:
fdivp st(1), st(0)
mov eax, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
add esp, 8
fstp dword ptr [esp]
push edi
push eax
call near ptr _ZN17CVehicleRecording21InterpolateInfoForCarEP8CVehicleP22CVehicleStateEachFramef
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
mov eax, dword ptr [ecx + 0594h]
add esp, 0Ch
cmp eax, 6
jne short loc_45a866
call near ptr sub_6f6cc0
loc_45a866:
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
mov edx, dword ptr [ecx]
push ebp
call dword ptr [edx + 05Ch]
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
call near ptr _ZN9CPhysical12RemoveAndAddEv
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
call near ptr CEntity__updateRwMatrix
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov ecx, dword ptr [ebx*4 + _ZN17CVehicleRecording19pVehicleForPlaybackE]
mov eax, dword ptr [ecx + 014h]
cmp eax, ebp
je short loc_45a8aa
add eax, 030h
jmp short loc_45a8ad
loc_45a8aa:
lea eax, [ecx + 4]
loc_45a8ad:
mov edx, dword ptr [eax]
push 1
push ecx
push 040A00000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _Z44MarkSurroundingEntitiesForCollisionWithTrain7CVectorfP7CEntityb
add esp, 018h
jmp short loc_45a8dd
loc_45a8d4:
push ebx
call near ptr _ZN17CVehicleRecording21StopPlaybackWithIndexEi
loc_45a8da:
add esp, 4
loc_45a8dd:
inc ebx
cmp ebx, 010h
jl near ptr loc_45a630
loc_45a8e7:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h
.text ends
end

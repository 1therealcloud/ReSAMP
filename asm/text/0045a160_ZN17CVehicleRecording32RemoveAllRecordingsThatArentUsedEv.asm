.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern unk_97d884:byte
extern unk_97f634:byte
public _ZN17CVehicleRecording32RemoveAllRecordingsThatArentUsedEv
public loc_45a16c
public loc_45a194
public loc_45a1a7
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording32RemoveAllRecordingsThatArentUsedEv:
push esi
push edi
xor edi, edi
mov esi, offset unk_97d884
lea esp, [esp]
loc_45a16c:
mov eax, dword ptr [esi]
test eax, eax
je short loc_45a194
mov cl, byte ptr [esi + 8]
test cl, cl
jne short loc_45a194
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
lea eax, [edi + 0649Bh]
push eax
mov dword ptr [esi], 0
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 8
loc_45a194:
add esi, 010h
inc edi
cmp esi, offset unk_97f634
jl short loc_45a16c
pop edi
pop esi
ret
db 0EBh,01Eh ; jmp 0x45a1c3
jmp short loc_45a1a7
loc_45a1a7:
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end

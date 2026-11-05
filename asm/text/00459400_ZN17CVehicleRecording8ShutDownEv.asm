.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern unk_97d884:byte
extern unk_97f634:byte
public _ZN17CVehicleRecording8ShutDownEv
public loc_45940c
public loc_45942d
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording8ShutDownEv:
push esi
push edi
xor edi, edi
mov esi, offset unk_97d884
lea esp, [esp]
loc_45940c:
mov eax, dword ptr [esi]
test eax, eax
je short loc_45942d
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
lea eax, [edi + 0649Bh]
push eax
mov dword ptr [esi], 0
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 8
loc_45942d:
add esi, 010h
inc edi
cmp esi, offset unk_97f634
jl short loc_45940c
pop edi
pop esi
ret
ffreep st(4)
cli
db 0FFh
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern unk_97d884:byte
extern unk_97f634:byte
public _ZN17CVehicleRecording19RemoveRecordingFileEi
public loc_45a0b0
public loc_45a0dd
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording19RemoveRecordingFileEi:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
mov esi, offset unk_97d884
mov edi, edi
loc_45a0b0:
cmp dword ptr [esi - 4], ebx
jne short loc_45a0dd
mov eax, dword ptr [esi]
test eax, eax
je short loc_45a0dd
mov cl, byte ptr [esi + 8]
test cl, cl
jne short loc_45a0dd
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
lea eax, [edi + 0649Bh]
push eax
mov dword ptr [esi], 0
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 8
loc_45a0dd:
add esi, 010h
inc edi
cmp esi, offset unk_97f634
jl short loc_45a0b0
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end

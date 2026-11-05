.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN17CVehicleRecording15SmoothRecordingEi:near
extern unk_97d884:byte
extern unk_97d888:byte
public _ZN17CVehicleRecording4LoadEP8RwStreamii
public loc_45a941
public loc_45a959
public loc_45a966
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording4LoadEP8RwStreamii:
mov eax, dword ptr [esp + 0Ch]
push ebx
push esi
push edi
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov ebx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
push 098967Fh
mov esi, ebx
push eax
shl esi, 4
push edi
mov dword ptr [esi + unk_97d884], eax
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 0
push edi
mov dword ptr [esi + unk_97d888], eax
call near ptr _Z13RwStreamCloseP8RwStreamPv
mov ecx, dword ptr [esi + unk_97d888]
add esp, 01Ch
xor eax, eax
test ecx, ecx
jle short loc_45a966
mov ecx, dword ptr [esi + unk_97d884]
loc_45a941:
mov edx, eax
shr edx, 5
shl edx, 5
cmp dword ptr [ecx + edx*1], 0
jne short loc_45a959
test eax, eax
je short loc_45a959
mov dword ptr [esi + unk_97d888], eax
loc_45a959:
mov edx, dword ptr [esi + unk_97d888]
add eax, 020h
cmp eax, edx
jl short loc_45a941
loc_45a966:
push ebx
call near ptr _ZN17CVehicleRecording15SmoothRecordingEi
add esp, 4
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

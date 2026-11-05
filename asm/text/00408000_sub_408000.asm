.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming17ms_vehiclesLoadedE:byte
extern _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi:near
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern _ZN11CPopulation16m_LoadedGangCarsE:byte
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup9AddMemberEi:near
extern unk_c0ec9c:byte
extern unk_c0ecb0:byte
extern unk_c0ecb2:byte
extern unk_c0f074:byte
extern unk_c0f26e:byte
public sub_408000
public loc_408020
public loc_408031
public loc_408048
public loc_408055
public loc_408064
public loc_408075
public loc_40807c
public loc_408088
.text segment byte public use32 'CODE'
sub_408000:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov byte ptr [eax + 050h], 0
movsx ecx, word ptr ds:[unk_c0ecb2]
push ebp
push esi
xor eax, eax
test ecx, ecx
push edi
jle short loc_408031
loc_408020:
movzx edx, word ptr [eax*2 + unk_c0f26e]
cmp edx, ebx
je short loc_408075
inc eax
cmp eax, ecx
jl short loc_408020
loc_408031:
push ebx
call near ptr _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
add esp, 4
test al, al
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
jne short loc_408048
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
loc_408048:
push ebx
call near ptr _ZN15CLoadedCarGroup9AddMemberEi
mov esi, offset unk_c0ec9c
xor edi, edi
loc_408055:
movsx edx, word ptr [esi]
xor eax, eax
test edx, edx
jle short loc_408088
lea ecx, [edi + unk_c0f074]
loc_408064:
movzx ebp, word ptr [ecx]
cmp ebp, ebx
je short loc_40807c
inc eax
add ecx, 2
cmp eax, edx
jl short loc_408064
jmp short loc_408088
loc_408075:
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
jmp short loc_408048
loc_40807c:
push ebx
lea ecx, [edi + _ZN11CPopulation16m_LoadedGangCarsE]
call near ptr _ZN15CLoadedCarGroup9AddMemberEi
loc_408088:
add esi, 2
add edi, 02Eh
cmp esi, offset unk_c0ecb0
jl short loc_408055
push ebx
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup9AddMemberEi
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

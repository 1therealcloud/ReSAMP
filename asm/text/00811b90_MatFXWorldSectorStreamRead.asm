.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern __rpMatFXPipelineWorldSectorSetup:near
extern unk_c9ab88:byte
public _MatFXWorldSectorStreamRead
public loc_811bab
public loc_811bdb
.text segment byte public use32 'CODE'
_MatFXWorldSectorStreamRead:
push edi
mov edi, dword ptr [esp + 8]
lea eax, [esp + 8]
push 4
push eax
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_811bab
pop edi
ret
loc_811bab:
mov eax, dword ptr [esp + 8]
push esi
test eax, eax
je short loc_811bdb
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[unk_c9ab88]
lea esi, [ecx + eax*1]
mov ecx, dword ptr [ecx + eax*1]
test ecx, ecx
jne short loc_811bdb
push eax
call near ptr __rpMatFXPipelineWorldSectorSetup
add esp, 4
test eax, eax
je short loc_811bdb
mov dword ptr [esi], 1
loc_811bdb:
mov eax, edi
pop esi
pop edi
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern __rpMatFXPipelineAtomicSetup:near
extern unk_c9ab84:byte
public _MatFXAtomicStreamRead
public loc_811aab
public loc_811adb
.text segment byte public use32 'CODE'
_MatFXAtomicStreamRead:
push edi
mov edi, dword ptr [esp + 8]
lea eax, [esp + 8]
push 4
push eax
push edi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_811aab
pop edi
ret
loc_811aab:
mov eax, dword ptr [esp + 8]
push esi
test eax, eax
je short loc_811adb
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[unk_c9ab84]
lea esi, [ecx + eax*1]
mov ecx, dword ptr [ecx + eax*1]
test ecx, ecx
jne short loc_811adb
push eax
call near ptr __rpMatFXPipelineAtomicSetup
add esp, 4
test eax, eax
je short loc_811adb
mov dword ptr [esi], 1
loc_811adb:
mov eax, edi
pop esi
pop edi
ret
.text ends
end

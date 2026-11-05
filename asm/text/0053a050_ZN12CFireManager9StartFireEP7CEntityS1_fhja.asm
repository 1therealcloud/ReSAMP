.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN4CPed14IsPedInControlEv:near
extern _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK14CDamageManager15GetEngineStatusEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern random:near
extern unk_b728e0:byte
public _ZN12CFireManager9StartFireEP7CEntityS1_fhja
public loc_53a07d
public loc_53a0a7
public loc_53a0b7
public loc_53a0c5
public loc_53a0cc
public loc_53a0d0
public loc_53a0e7
public loc_53a12d
public loc_53a139
public loc_53a15b
public loc_53a165
public loc_53a171
public loc_53a174
public loc_53a1bf
public loc_53a1e9
public loc_53a202
public loc_53a213
public loc_53a22d
public loc_53a23d
public loc_53a256
public loc_53a266
.text segment byte public use32 'CODE'
_ZN12CFireManager9StartFireEP7CEntityS1_fhja:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
mov esi, ecx
jne short loc_53a07d
mov eax, dword ptr [edi + 0730h]
test eax, eax
jne short loc_53a0c5
mov ecx, edi
call near ptr _ZN4CPed14IsPedInControlEv
test al, al
jne short loc_53a0a7
pop edi
xor eax, eax
pop esi
ret 018h
loc_53a07d:
cmp al, 2
jne short loc_53a0b7
mov eax, dword ptr [edi + 0490h]
test eax, eax
jne short loc_53a0c5
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne short loc_53a0a7
lea ecx, [edi + 05A0h]
call near ptr _ZNK14CDamageManager15GetEngineStatusEv
cmp eax, 0E1h
jae short loc_53a0c5
loc_53a0a7:
test dword ptr [edi + 040h], 080000h
je short loc_53a0cc
pop edi
xor eax, eax
pop esi
ret 018h
loc_53a0b7:
cmp al, 4
jne short loc_53a0cc
mov eax, dword ptr [edi + 0164h]
test eax, eax
je short loc_53a0cc
loc_53a0c5:
pop edi
xor eax, eax
pop esi
ret 018h
loc_53a0cc:
xor eax, eax
mov ecx, esi
loc_53a0d0:
test byte ptr [ecx], 3
je short loc_53a0e7
inc eax
add ecx, 028h
cmp eax, 03Ch
jl short loc_53a0d0
xor esi, esi
pop edi
mov eax, esi
pop esi
ret 018h
loc_53a0e7:
lea eax, [eax + eax*4]
lea esi, [esi + eax*8]
test esi, esi
je near ptr loc_53a266
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_53a139
push -1
mov dword ptr [edi + 0730h], esi
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [esp + 014h]
add esp, 4
test eax, eax
je short loc_53a165
cmp dword ptr [edi + 0598h], 6
push eax
push edi
jne short loc_53a12d
push 0Eh
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
jmp short loc_53a165
loc_53a12d:
push 0Dh
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
jmp short loc_53a165
loc_53a139:
cmp al, 2
jne short loc_53a15b
mov eax, dword ptr [esp + 010h]
test eax, eax
mov dword ptr [edi + 0490h], esi
je short loc_53a165
mov ecx, eax
push ecx
push edi
push 0Fh
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
jmp short loc_53a165
loc_53a15b:
cmp al, 4
jne short loc_53a165
mov dword ptr [edi + 0164h], esi
loc_53a165:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_53a171
add eax, 030h
jmp short loc_53a174
loc_53a171:
lea eax, [edi + 4]
loc_53a174:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
push ebp
mov ebp, dword ptr [eax + 8]
mov al, byte ptr [esi]
and al, 0F5h
or al, 011h
mov byte ptr [esi], al
lea eax, [esi + 4]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ebp
mov dword ptr [esi + 01Ch], 03F800000h
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
pop ebp
jne short loc_53a1bf
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_53a1bf
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 091Dh
mov dword ptr [esi + 018h], edx
jmp short loc_53a202
loc_53a1bf:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
push 03E8h
push 0
jne short loc_53a1e9
call near ptr random
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea edx, [eax + ecx*1 + 0BB8h]
add esp, 8
mov dword ptr [esi + 018h], edx
jmp short loc_53a202
loc_53a1e9:
call near ptr random
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 024h]
add eax, edx
add esp, 8
add eax, ecx
mov dword ptr [esi + 018h], eax
loc_53a202:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
push ebx
lea ebx, [esi + 010h]
je short loc_53a213
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_53a213:
push ebx
mov ecx, edi
mov dword ptr [ebx], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea edi, [esi + 014h]
je short loc_53a22d
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_53a22d:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
mov dword ptr [edi], ecx
je short loc_53a23d
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_53a23d:
mov bl, byte ptr [esi]
movsx eax, byte ptr [esp + 024h]
or bl, 4
mov byte ptr [esi], bl
mov ecx, dword ptr ds:[unk_b728e0]
cmp eax, ecx
pop ebx
jl short loc_53a256
mov eax, ecx
loc_53a256:
mov byte ptr [esi + 020h], al
push 0
lea eax, [esi + 4]
push eax
mov ecx, esi
call near ptr _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
loc_53a266:
pop edi
mov eax, esi
pop esi
ret 018h
db 090h,090h,090h
.text ends
end

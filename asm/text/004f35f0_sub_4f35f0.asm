.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CAudioFileQT__constructor:near
extern _CAudioFileWindowsMedia__constructor:near
extern _ZN13CAEDataStream10InitialiseEv:near
extern _ZN13CAEDataStreamC2EiPciib:near
extern _ZN13CAEDataStreamD2Ev:near
extern _ZN14CAEWaveDecoderC2EP13CAEDataStream:near
extern _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZdlPv:near
extern _Znwj:near
extern _eh_handler_4f35f0:near
extern gta_empty_string:byte
extern sub_4f3050:near
public sub_4f35f0
public loc_4f3626
public loc_4f36a7
public loc_4f36af
public loc_4f36dc
public loc_4f36de
public loc_4f3719
public loc_4f371b
public loc_4f3730
public loc_4f376a
public loc_4f378e
public loc_4f37b4
public loc_4f37b6
public loc_4f37c6
public loc_4f37d6
.text segment byte public use32 'CODE'
sub_4f35f0:
push -1
push offset _eh_handler_4f35f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push edi
mov edi, ecx
mov al, byte ptr [edi + 4]
test al, al
jne short loc_4f3626
pop edi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_4f3626:
push ebp
push esi
mov esi, dword ptr [esp + 024h]
test esi, esi
jl near ptr loc_4f3719
movzx eax, word ptr [edi + 6]
cmp esi, eax
jge near ptr loc_4f3719
mov ecx, dword ptr [edi]
lea ebp, [esi + esi*2]
shl ebp, 2
mov edx, dword ptr [ecx + ebp*1 + 8]
mov al, byte ptr [edx + edi*1 + 8]
test al, al
je near ptr loc_4f3719
push esi
mov ecx, edi
call near ptr sub_4f3050
mov ebx, eax
test ebx, ebx
je near ptr loc_4f3719
mov eax, dword ptr [edi]
cmp dword ptr [eax + ebp*1 + 8], 4
mov dword ptr [esp + 024h], 0
jne short loc_4f36af
push 0C4h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_4f36a7
push esi
push ebx
mov ecx, eax
call near ptr _CAudioFileQT__constructor
mov dword ptr [esp + 024h], eax
jmp short loc_4f371b
loc_4f36a7:
xor eax, eax
mov dword ptr [esp + 024h], eax
jmp short loc_4f371b
loc_4f36af:
push 028h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_4f36dc
push 0
push 0
push 0
push ebx
push esi
mov ecx, eax
call near ptr _ZN13CAEDataStreamC2EiPciib
mov esi, eax
jmp short loc_4f36de
loc_4f36dc:
xor esi, esi
loc_4f36de:
test esi, esi
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
je short loc_4f3719
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
mov ecx, esi
call near ptr _ZN13CAEDataStream10InitialiseEv
push offset gta_empty_string
mov bl, al
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
test bl, bl
jne short loc_4f3730
mov ecx, esi
call near ptr _ZN13CAEDataStreamD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4f3719:
xor eax, eax
loc_4f371b:
mov ecx, dword ptr [esp + 014h]
pop esi
pop ebp
pop edi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_4f3730:
mov ecx, dword ptr [edi]
mov ebp, dword ptr [ecx + ebp*1 + 8]
dec ebp
je short loc_4f378e
dec ebp
je short loc_4f376a
dec ebp
jne near ptr loc_4f37c6
push 020038h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 4
je short loc_4f37b4
push esi
mov ecx, eax
call near ptr _CAudioFileWindowsMedia__constructor
jmp short loc_4f37b6
loc_4f376a:
push 03Ch
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 3
je short loc_4f37b4
push esi
mov ecx, eax
call near ptr _ZN14CAEWaveDecoderC2EP13CAEDataStream
jmp short loc_4f37b6
loc_4f378e:
push 028h
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 2
je short loc_4f37b4
push 1
push esi
mov ecx, eax
call near ptr _ZN16CAEVorbisDecoderC2EP13CAEDataStreamb
jmp short loc_4f37b6
loc_4f37b4:
xor eax, eax
loc_4f37b6:
test eax, eax
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esp + 024h], eax
jne short loc_4f37d6
loc_4f37c6:
mov ecx, esi
call near ptr _ZN13CAEDataStreamD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4f37d6:
mov eax, dword ptr [esp + 024h]
jmp near ptr loc_4f371b
db 090h
.text ends
end

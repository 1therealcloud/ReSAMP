.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern ??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z:near
extern ??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ:near
extern CTaskComplexFleeEntity__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTask_86F7F0__constructor:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4bf9b0:near
extern random:near
extern sub_4bc3e0:near
extern unk_86f660:byte
extern unk_86f664:byte
extern unk_86f668:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_86f684:byte
extern unk_86f688:byte
extern unk_86f68c:byte
extern unk_c18ce4:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bf9b0
public loc_4bfa10
public loc_4bfa2b
public loc_4bfa57
public loc_4bfa81
public loc_4bfaab
public loc_4bfaec
public loc_4bfb1f
public loc_4bfb79
public loc_4bfbaa
public loc_4bfbdf
public loc_4bfbf5
public loc_4bfc28
public loc_4bfcd2
public loc_4bfd1b
public loc_4bfd8a
public loc_4bfdd7
public loc_4bfe26
public loc_4bfe5f
public loc_4bfeba
public loc_4bfebc
public loc_4bfef4
public loc_4bff62
public loc_4bffab
public loc_4bffda
public loc_4c0024
public loc_4c0050
public loc_4c0095
public loc_4c00ca
public loc_4c00e0
public loc_4c00fb
public loc_4c00fd
public def_4BFA09
public jpt_4BFA09
public loc_4c0124
.text segment byte public use32 'CODE'
sub_4bf9b0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bf9b0
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
movsx eax, word ptr [edi + 0Eh]
cmp eax, 02D6h
mov ebx, ecx
db 0Fh,08Fh,04Bh,02h,00h,00h ; jg 0x4bfc28
db 0Fh,084h,096h,01h,00h,00h ; je 0x4bfb79
cmp eax, 0106h
db 0Fh,08Fh,0BDh,00h,00h,00h ; jg 0x4bfaab
db 0Fh,084h,08Dh,00h,00h,00h ; je 0x4bfa81
sub eax, 0C8h
cmp eax, 03Dh
db 0Fh,087h,0FEh,06h,00h,00h ; ja 0x4c0100
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4c0124]
dd offset loc_4c0124
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4c0114]
dd offset jpt_4BFA09
loc_4bfa10:
mov dword ptr [ebx + 024h], 0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_4bfa2b:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0Ch
je near ptr loc_4c00fb
push 0
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
jmp near ptr loc_4c00fd
loc_4bfa57:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0Dh
je near ptr loc_4c00fb
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ
jmp near ptr loc_4c00fd
loc_4bfa81:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0Eh
je near ptr loc_4c00fb
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ
jmp near ptr loc_4c00fd
loc_4bfaab:
sub eax, 019Fh
je short loc_4bfb1f
sub eax, 0Ch
je short loc_4bfaec
sub eax, 056h
jne near ptr def_4BFA09
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0Ah
je near ptr loc_4c00fb
push 0
mov ecx, eax
call near ptr ??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z
jmp near ptr loc_4c00fd
loc_4bfaec:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 016h
je near ptr loc_4c00fb
push -1
push 0E0FFh
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4c00fd
loc_4bfb1f:
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [ecx + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
jne near ptr def_4BFA09
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
test esi, esi
mov dword ptr [esp + 014h], 0Bh
je near ptr loc_4c00fb
push -1
push 01388h
push 07D0h
call near ptr random
add esp, 8
push eax
push 0
mov ecx, esi
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4c00fd
loc_4bfb79:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4bfbaa
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4bfbaa
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 010h
jmp near ptr loc_4c00ca
loc_4bfbaa:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 0478h]
test ah, 8
mov esi, dword ptr [esp + 020h]
je short loc_4bfbdf
cmp dword ptr [esi + 0598h], 6
jne short loc_4bfbdf
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 011h
jmp near ptr loc_4c0050
loc_4bfbdf:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 012h
loc_4bfbf5:
test eax, eax
je near ptr loc_4c00fb
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4c00fd
loc_4bfc28:
cmp eax, 039Fh
jg near ptr loc_4bfef4
je near ptr loc_4bfe5f
sub eax, 02D9h
je near ptr loc_4bfdd7
sub eax, 0B4h
je near ptr loc_4bfd1b
sub eax, 2
jne near ptr def_4BFA09
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 0478h]
test ah, 8
mov esi, dword ptr [esp + 020h]
je short loc_4bfcd2
mov eax, dword ptr [esi + 0598h]
cmp eax, 6
jne short loc_4bfcd2
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 6
je near ptr loc_4bfeba
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f68c]
push edx
mov edx, dword ptr ds:[unk_86f688]
push ecx
mov ecx, dword ptr ds:[unk_86f684]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push 1
push esi
mov ecx, eax
call near ptr CTask_86F7F0__constructor
jmp near ptr loc_4bfebc
loc_4bfcd2:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 7
je near ptr loc_4bfeba
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4bfebc
loc_4bfd1b:
mov edx, dword ptr [ebx]
mov eax, dword ptr [edx + 0478h]
test ah, 8
je short loc_4bfd8a
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 8
je near ptr loc_4bfeba
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f68c]
push edx
mov edx, dword ptr ds:[unk_86f688]
push ecx
mov ecx, dword ptr ds:[unk_86f684]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
mov edx, dword ptr [esp + 038h]
push ecx
push 1
push edx
mov ecx, eax
call near ptr CTask_86F7F0__constructor
jmp near ptr loc_4bfebc
loc_4bfd8a:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 9
je near ptr loc_4bfeba
mov ecx, dword ptr ds:[unk_86f668]
mov edx, dword ptr ds:[unk_86f664]
push ecx
mov ecx, dword ptr ds:[unk_86f660]
push edx
mov edx, dword ptr ds:[unk_c18ce4]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push 0
push ecx
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
jmp near ptr loc_4bfebc
loc_4bfdd7:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4bfe26
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4bfe26
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 013h
je near ptr loc_4c00fb
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z
jmp near ptr loc_4c00fd
loc_4bfe26:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 014h
je near ptr loc_4c00fb
mov ecx, dword ptr [esp + 020h]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp near ptr loc_4c00fd
loc_4bfe5f:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0Fh
je short loc_4bfeba
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f68c]
push ecx
mov ecx, dword ptr ds:[unk_86f688]
push edx
mov edx, dword ptr ds:[unk_86f684]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
push 1
push ecx
mov ecx, eax
call near ptr CTask_86F7F0__constructor
jmp short loc_4bfebc
loc_4bfeba:
xor eax, eax
loc_4bfebc:
mov ecx, dword ptr [ebx]
push 0
push 0
push 0
push 03F800000h
push 0
push 0B2h
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
mov dword ptr [ebx + 024h], eax
call near ptr _ZN4CPed3SayEtjfhhh
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_4bfef4:
sub eax, 03E8h
je near ptr loc_4bffda
sub eax, 01Ch
je near ptr loc_4bffab
sub eax, 04Dh
jne near ptr def_4BFA09
mov esi, dword ptr [esp + 020h]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4bfa10
mov edx, dword ptr [ebx]
push edi
push esi
push edx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4bff62
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 4
je near ptr loc_4c00fb
push 0
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4c00fd
loc_4bff62:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 5
je near ptr loc_4c00fb
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4c00fd
loc_4bffab:
push 048h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 015h
je near ptr loc_4c00fb
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, eax
call near ptr _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed
jmp near ptr loc_4c00fd
loc_4bffda:
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [ebx]
push edi
push esi
push edx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4c0024
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_4c00fb
push 1
push 0
push 0
push 0
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp near ptr loc_4c00fd
loc_4c0024:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 0478h]
test ch, 8
je short loc_4c0095
cmp dword ptr [esi + 0598h], 6
jne short loc_4c0095
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 1
loc_4c0050:
test eax, eax
je near ptr loc_4c00fb
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f68c]
push edx
mov edx, dword ptr ds:[unk_86f688]
push ecx
mov ecx, dword ptr ds:[unk_86f684]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push 1
push esi
mov ecx, eax
call near ptr CTask_86F7F0__constructor
jmp short loc_4c00fd
loc_4c0095:
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4c00e0
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4c00e0
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4c00e0
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 2
loc_4c00ca:
test eax, eax
je short loc_4c00fb
mov edx, dword ptr [ebx]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp short loc_4c00fd
loc_4c00e0:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], 3
jmp near ptr loc_4bfbf5
loc_4c00fb:
xor eax, eax
loc_4c00fd:
mov dword ptr [ebx + 024h], eax
def_4BFA09:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 8
jpt_4BFA09:
dd offset loc_4bfa10
dd offset loc_4bfa2b
dd offset loc_4bfa57
dd offset def_4BFA09
loc_4c0124:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,01h,03h,03h,02h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

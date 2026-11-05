.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ:near
extern ??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ:near
extern ??0CTaskSimpleCower@@QAE@XZ:near
extern ??0CTaskSimpleHandsUp@@QAE@H@Z:near
extern CTaskComplexFleeEntity__ctor:near
extern CTaskComplexReactToGunAimedAt__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTask_86F7F0__constructor:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4c2840:near
extern sub_4bc3e0:near
extern sub_601bc0:near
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
public sub_4c2840
public loc_4c28b6
public loc_4c28ff
public loc_4c291a
public loc_4c2975
public loc_4c29a8
public loc_4c29b4
public loc_4c29de
public loc_4c2a0d
public loc_4c2a58
public loc_4c2a84
public loc_4c2aae
public loc_4c2ad8
public loc_4c2b0b
public loc_4c2b36
public loc_4c2b94
public loc_4c2baf
public loc_4c2bf8
public loc_4c2c43
public loc_4c2c70
public loc_4c2cb8
public loc_4c2cce
public loc_4c2d01
public loc_4c2d5f
public loc_4c2dca
public loc_4c2de0
public loc_4c2e13
public loc_4c2e37
public loc_4c2e77
public loc_4c2e92
public loc_4c2e94
public def_4C29A1
public jpt_4C29A1
public loc_4c2ed0
.text segment byte public use32 'CODE'
sub_4c2840:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4c2840
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
mov esi, dword ptr [ebx + 014h]
mov ebp, ecx
mov ecx, dword ptr [ebp]
push edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
db 0Fh,085h,025h,06h,00h,00h ; jne 0x4c2e97
mov edi, dword ptr [esp + 024h]
test edi, edi
je near ptr loc_4c291a
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 038Dh
je short loc_4c28ff
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 038Ch
je short loc_4c28ff
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 038Fh
je short loc_4c28b6
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 038Eh
jne short loc_4c291a
loc_4c28b6:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
db 0Fh,084h,0BEh,05h,00h,00h ; je 0x4c2e92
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
db 0E9h,095h,05h,00h,00h ; jmp 0x4c2e94
loc_4c28ff:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 0
db 0E9h,0C6h,04h,00h,00h ; jmp 0x4c2de0
loc_4c291a:
mov eax, dword ptr [ebp]
mov cl, byte ptr [eax + 0484h]
cmp cl, 1
jne short loc_4c2975
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_4c2975
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_4c2975
test esi, esi
je short loc_4c2975
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4c2975
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edx + 047Ch]
push esi
call near ptr sub_601bc0
test al, al
jne short loc_4c2975
mov word ptr [ebx + 0Eh], 03E8h
loc_4c2975:
movsx eax, word ptr [ebx + 0Eh]
cmp eax, 0259h
db 0Fh,08Fh,0B2h,01h,00h,00h ; jg 0x4c2b36
db 0Fh,084h,081h,01h,00h,00h ; je 0x4c2b0b
sub eax, 0C8h
cmp eax, 0E3h
db 0Fh,087h,0FDh,04h,00h,00h ; ja 0x4c2e97
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4c2ed0]
dd offset loc_4c2ed0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4c2eac]
dd offset jpt_4C29A1
loc_4c29a8:
mov dword ptr [ebp + 024h], 0
jmp near ptr def_4C29A1
loc_4c29b4:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr loc_4c2e92
mov ecx, eax
call near ptr ??0CTaskSimpleCower@@QAE@XZ
jmp near ptr loc_4c2e94
loc_4c29de:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je near ptr loc_4c2e92
push 01388h
mov ecx, eax
call near ptr ??0CTaskSimpleHandsUp@@QAE@H@Z
jmp near ptr loc_4c2e94
loc_4c2a0d:
mov ecx, dword ptr [ebp]
mov ecx, dword ptr [ecx + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
jne near ptr def_4C29A1
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr loc_4c2e92
push -1
push 01388h
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4c2e94
loc_4c2a58:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0Eh
je near ptr loc_4c2e92
push 0
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
jmp near ptr loc_4c2e94
loc_4c2a84:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0Fh
je near ptr loc_4c2e92
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractorRun@@QAE@XZ
jmp near ptr loc_4c2e94
loc_4c2aae:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 010h
je near ptr loc_4c2e92
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractorSprint@@QAE@XZ
jmp near ptr loc_4c2e94
loc_4c2ad8:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 015h
je near ptr loc_4c2e92
push -1
push 0967Fh
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4c2e94
loc_4c2b0b:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr loc_4c2e92
push esi
mov ecx, eax
call near ptr CTaskComplexReactToGunAimedAt__ctor
jmp near ptr loc_4c2e94
loc_4c2b36:
cmp eax, 039Fh
jg near ptr loc_4c2d5f
je near ptr loc_4c2d01
sub eax, 02D6h
je near ptr loc_4c2bf8
sub eax, 0B7h
je short loc_4c2baf
sub eax, 2
jne near ptr def_4C29A1
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 0478h]
test ah, 8
je short loc_4c2b94
cmp dword ptr [esi + 0598h], 6
jne short loc_4c2b94
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 0Bh
jmp near ptr loc_4c2c70
loc_4c2b94:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 0Ch
jmp near ptr loc_4c2cce
loc_4c2baf:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0Ah
je near ptr loc_4c2e92
mov edx, dword ptr ds:[unk_86f668]
mov ecx, dword ptr ds:[unk_86f664]
push edx
mov edx, dword ptr ds:[unk_86f660]
push ecx
mov ecx, dword ptr ds:[unk_c18ce4]
push edx
push ecx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
jmp near ptr loc_4c2e94
loc_4c2bf8:
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_4c2c43
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4c2c43
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 011h
je near ptr loc_4c2e92
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp near ptr loc_4c2e94
loc_4c2c43:
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 0478h]
test ah, 8
je short loc_4c2cb8
cmp dword ptr [esi + 0598h], 6
jne short loc_4c2cb8
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 012h
loc_4c2c70:
test eax, eax
je near ptr loc_4c2e92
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
jmp near ptr loc_4c2e94
loc_4c2cb8:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 013h
loc_4c2cce:
test eax, eax
je near ptr loc_4c2e92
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
jmp near ptr loc_4c2e94
loc_4c2d01:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0Dh
je near ptr loc_4c2e92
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
push edx
push 1
push esi
mov ecx, eax
call near ptr CTask_86F7F0__constructor
jmp near ptr loc_4c2e94
loc_4c2d5f:
sub eax, 03E8h
je near ptr loc_4c2e37
sub eax, 01Ch
je near ptr loc_4c2e13
sub eax, 04Dh
jne near ptr def_4C29A1
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_4c29a8
mov eax, dword ptr [ebp]
push ebx
push esi
push eax
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4c2dca
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 8
je near ptr loc_4c2e92
push 0
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4c2e94
loc_4c2dca:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 9
loc_4c2de0:
test eax, eax
je near ptr loc_4c2e92
mov ecx, dword ptr ds:[unk_86f668]
mov edx, dword ptr ds:[unk_86f664]
push ecx
mov ecx, dword ptr ds:[unk_86f660]
push edx
mov edx, dword ptr ds:[unk_c18ce4]
push ecx
push edx
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
jmp near ptr loc_4c2e94
loc_4c2e13:
push 048h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 014h
je short loc_4c2e92
push esi
mov ecx, eax
call near ptr _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed
jmp short loc_4c2e94
loc_4c2e37:
mov eax, dword ptr [ebp]
push ebx
push esi
push eax
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4c2e77
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 6
je short loc_4c2e92
push 1
push 0
push 0
push 0
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4c2e94
loc_4c2e77:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 7
jmp near ptr loc_4c2de0
loc_4c2e92:
xor eax, eax
loc_4c2e94:
mov dword ptr [ebp + 024h], eax
def_4C29A1:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
jpt_4C29A1:
dd offset loc_4c29a8
dd offset loc_4c2a58
dd offset loc_4c2a84
dd offset loc_4c2aae
dd offset loc_4c29b4
dd offset loc_4c29de
dd offset loc_4c2a0d
dd offset loc_4c2ad8
dd offset def_4C29A1
loc_4c2ed0:
db 00h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,01h,08h,08h,02h,03h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,04h,05h,08h,06h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,07h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

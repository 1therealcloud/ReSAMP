.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexInvestigateDeadPed__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4b9470:near
extern aCompdeadpedres:byte
extern g_ikChainMan:byte
extern sub_509dc0:near
extern unk_85b9f4:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_b6f081:byte
extern unk_b6f19c:byte
extern unk_b6f1a8:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4b9470
public loc_4b94a6
public loc_4b94b4
public loc_4b94b7
public loc_4b95cc
public loc_4b9622
public loc_4b963d
public loc_4b9661
public loc_4b96aa
public loc_4b96ac
public loc_4b96af
.text segment byte public use32 'CODE'
sub_4b9470:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9470
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, dword ptr [ebx + 014h]
test esi, esi
push edi
mov edi, ecx
je near ptr loc_4b96af
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_4b94a6
lea edx, [esi + 4]
loc_4b94a6:
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4b94b4
add eax, 030h
jmp short loc_4b94b7
loc_4b94b4:
lea eax, [ecx + 4]
loc_4b94b7:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fstp st(0)
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_4b95cc
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_85b9f4]
fnstsw ax
test ah, 5
jp near ptr loc_4b96af
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
jne near ptr loc_4b96af
mov ecx, dword ptr [edi]
push ecx
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne near ptr loc_4b96af
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
mov ax, word ptr [ecx + unk_b6f1a8]
db 066h,03Dh,07h,00h ; cmp ax, 7
je near ptr loc_4b96af
db 066h,03Dh,02Eh,00h ; cmp ax, 0x2e
je near ptr loc_4b96af
db 066h,03Dh,08h,00h ; cmp ax, 8
je near ptr loc_4b96af
db 066h,03Dh,033h,00h ; cmp ax, 0x33
je near ptr loc_4b96af
db 066h,03Dh,022h,00h ; cmp ax, 0x22
je near ptr loc_4b96af
db 066h,03Dh,010h,00h ; cmp ax, 0x10
je near ptr loc_4b96af
db 066h,03Dh,02Dh,00h ; cmp ax, 0x2d
je near ptr loc_4b96af
lea ecx, [ecx + unk_b6f19c]
call near ptr sub_509dc0
test al, al
jne near ptr loc_4b96af
mov edx, dword ptr [edi]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 01F4h
push esi
push edx
push offset aCompdeadpedres
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_4b95cc:
movsx eax, word ptr [ebx + 0Eh]
cmp eax, 0258h
jg near ptr loc_4b9661
je short loc_4b963d
cmp eax, 0C8h
je short loc_4b9622
cmp eax, 01ABh
jne near ptr loc_4b96af
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je near ptr loc_4b96aa
push -1
push 0E0FFh
push 0
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
jmp near ptr loc_4b96ac
loc_4b9622:
mov dword ptr [edi + 024h], 0
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_4b963d:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_4b96aa
push esi
mov ecx, eax
call near ptr CTaskComplexInvestigateDeadPed__ctor
jmp short loc_4b96ac
loc_4b9661:
cmp eax, 038Fh
jne short loc_4b96af
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4b96aa
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4b96ac
loc_4b96aa:
xor eax, eax
loc_4b96ac:
mov dword ptr [edi + 024h], eax
loc_4b96af:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z:near
extern ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z:near
extern CCheat__ToggleCheat:near
extern CHud__HelpMessageShown:near
extern CTask_8700A8__constructor:near
extern ScriptParams:byte
extern TheText:byte
extern _CPool_CPed__handleOf:near
extern _CPool_CVehicle__handleOf:near
extern _Z13FindPlayerPedi:near
extern _ZN10C3dMarkers15User3dMarkerSetEfffi:near
extern _ZN10C3dMarkers18User3dMarkerDeleteEi:near
extern _ZN10CGameLogic22bScriptCoopGameGoingOnE:byte
extern _ZN10CGameLogic30IsSkipWaitingForScriptToFadeInEv:near
extern _ZN10CGameLogic9SetUpSkipE7CVectorfbP8CVehicleb:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPlayerPed23ForceGroupToNeverFollowEb:near
extern _ZN11CTheScripts14bDrawCrossHairE:byte
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts24bDrawSubtitlesBeforeFadeE:byte
extern _ZN11CTheScripts26bDrawOddJobTitleBeforeFadeE:byte
extern _ZN11CTheScripts31bDisplayNonMiniGameHelpMessagesE:byte
extern _ZN14CConversations21SetUpConversationNodeEPcS0_S0_iii:near
extern _ZN14CRunningScript15StoreParametersEs:near
extern _ZN14CRunningScript17CollectParametersEs:near
extern _ZN14CRunningScript17UpdateCompareFlagEh:near
extern _ZN14CRunningScript19GivePedScriptedTaskEiP5CTaski:near
extern _ZN14CRunningScript23ReadTextLabelFromScriptEPch:near
extern _ZN14CRunningScript9IsPedDeadEP4CPed:near
extern _ZN17CScriptsForBrains31SwitchAllObjectBrainsWithThisIDEab:near
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN5CTasknwEj:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CVehicle24ms_forceVehicleLightsOffE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages16GxtStringCompareEPcS0_t:near
extern _ZN9CMessages18GetGxtStringLengthEPt:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _eh_handler_479da0:near
extern _mouseInvertY:byte
extern sub_43adb0:near
extern sub_601180:near
extern sub_661d30:near
extern unk_859ef8:byte
extern unk_86fca4:byte
extern unk_86fca8:byte
extern unk_86fcac:byte
extern unk_8d34ac:byte
extern unk_8d34b0:byte
extern unk_96918a:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
extern unk_a43c88:byte
extern unk_a43c8c:byte
extern unk_a43c90:byte
extern unk_a44b88:byte
extern unk_a95190:byte
extern unk_b6f0dc:byte
extern unk_b73424:byte
extern unk_b73428:byte
extern unk_b7ce38:byte
extern unk_ba677c:byte
extern unk_ba6793:byte
extern unk_ba6818:byte
public _ZN14CRunningScript25ProcessCommands2600To2699Ei
public @@opcode_0A28
public @@opcode_0A29
public @@opcode_0A2A
public loc_479edd
public @@opcode_0A2B
public @@opcode_0A2C
public @@opcode_0A2D
public @@opcode_0A2E
public loc_479f8c
public loc_479f94
public loc_479fd8
public loc_479fda
public @@opcode_0A2F
public @@opcode_0A30
public @@opcode_0A31
public @@opcode_0A32
public loc_47a0c1
public @@opcode_0A33
public loc_47a113
public @@opcode_0A35
public @@opcode_0A36
public @@opcode_0A37
public @@opcode_0A39
public @@opcode_0A3A
public loc_47a216
public loc_47a228
public @@opcode_0A3B
public @@opcode_0A3C
public @@opcode_0A3D
public loc_47a2bf
public @@opcode_0A3E
public loc_47a380
public loc_47a3fe
public loc_47a401
public loc_47a46f
public loc_47a474
public loc_47a482
public loc_47a492
public @@opcode_0A3F
public @@opcode_0A40
public loc_47a4f9
public loc_47a507
public @@opcode_0A41
public @@opcode_0A43
public @@opcode_0A44
public @@opcode_0A45
public loc_47a58b
public @@opcode_0A46
public loc_47a5ce
public @@opcode_0A47
public @@opcode_0A48
public @@opcode_0A4A
public @@opcode_0A4B
public loc_47a65c
public @@opcode_0A4C
public loc_47a67f
public @@opcode_0A49
public @@opcode_0A4E
public @@opcode_0A34
public def_479DD3
public loc_47a6a8
public @@opcode_table_26
.text segment byte public use32 'CODE'
_ZN14CRunningScript25ProcessCommands2600To2699Ei:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_479da0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 01C4h
push ebx
push ebp
push esi
add eax, 0FFFFF5D8h
cmp eax, 026h
push edi
mov edi, ecx
db 0Fh,087h,0D3h,08h,00h,00h ; ja 0x47a6a6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x47a6c4]
dd offset @@opcode_table_26
@@opcode_0A28:
push 2
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push eax
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
mov ecx, dword ptr ds:[unk_a43c7c]
mov esi, eax
test esi, esi
mov dword ptr [esp + 010h], ecx
je near ptr loc_47a507
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
je near ptr loc_47a507
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 010h], edx
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A29:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [ecx + 047Ch]
call near ptr sub_601180
test eax, eax
setne dl
mov byte ptr [esp + 010h], dl
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2A:
push 8
lea ecx, [esp + 03Ch]
push ecx
mov ecx, edi
call near ptr _ZN14CRunningScript23ReadTextLabelFromScriptEPch
lea edx, [esp + 038h]
push edx
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov esi, eax
mov byte ptr [esp + 010h], 0
call near ptr CHud__HelpMessageShown
test al, al
je short loc_479edd
push 0190h
lea eax, [esp + 048h]
push esi
push eax
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
lea ecx, [esp + 050h]
push ecx
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
lea edx, [esp + 054h]
push edx
call near ptr _ZN9CMessages18GetGxtStringLengthEPt
push eax
lea eax, [esp + 05Ch]
push offset _ZN4CHud20m_HelpMessageToPrintE
push eax
call near ptr _ZN9CMessages16GxtStringCompareEPcS0_t
add esp, 020h
mov byte ptr [esp + 010h], al
loc_479edd:
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2B:
xor edx, edx
mov dl, byte ptr ds:[unk_ba6793]
mov ecx, edi
push edx
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2C:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov al, byte ptr ds:[ScriptParams]
mov byte ptr ds:[_ZN11CTheScripts24bDrawSubtitlesBeforeFadeE], al
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2D:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov cl, byte ptr ds:[ScriptParams]
mov byte ptr ds:[_ZN11CTheScripts26bDrawOddJobTitleBeforeFadeE], cl
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2E:
push 7
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[unk_a43c7c]
mov esi, dword ptr ds:[unk_a43c8c]
cmp esi, -1
mov eax, dword ptr ds:[unk_a43c80]
mov ecx, dword ptr ds:[unk_a43c84]
mov ebp, dword ptr ds:[ScriptParams]
mov ebx, dword ptr ds:[unk_a43c88]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr ds:[unk_a43c90]
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 010h], edx
jne short loc_479f8c
mov esi, dword ptr ds:[unk_86fcac]
jmp short loc_479f94
loc_479f8c:
cmp esi, -2
jne short loc_479f94
or esi, 0FFFFFFFFh
loc_479f94:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 01DCh], 0
je short loc_479fd8
mov ecx, dword ptr ds:[unk_86fca8]
mov edx, dword ptr ds:[unk_86fca4]
push 1
push esi
push 1
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push ecx
lea edx, [esp + 038h]
push edx
push ebx
mov ecx, eax
call near ptr CTask_8700A8__constructor
jmp short loc_479fda
loc_479fd8:
xor eax, eax
loc_479fda:
mov ecx, dword ptr [esp + 01E4h]
push ecx
push eax
push ebp
mov ecx, edi
mov dword ptr [esp + 01E8h], 0FFFFFFFFh
call near ptr _ZN14CRunningScript19GivePedScriptedTaskEiP5CTaski
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A2F:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
neg edx
sbb edx, edx
and edx, 2
mov dword ptr ds:[_ZN11CTheScripts14bDrawCrossHairE], edx
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A30:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
mov esi, eax
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0C8h]
mov dword ptr [esi + 04C0h], 0447A0000h
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A31:
push 2
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edi, dword ptr ds:[unk_a43c7c]
mov ecx, dword ptr ds:[ScriptParams]
test edi, edi
setne al
push eax
push ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed23ForceGroupToNeverFollowEb
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A32:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edx
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
mov eax, dword ptr [eax + 0FCh]
test eax, eax
mov byte ptr [esp + 010h], 0
je short loc_47a0c1
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
jne short loc_47a0c1
mov byte ptr [esp + 010h], 1
loc_47a0c1:
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A33:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edx
call near ptr ?atHandle@?$CPool@VCPed@@@@QAEPAVCVehicle@@I@Z
mov ecx, dword ptr [eax + 0FCh]
or edx, 0FFFFFFFFh
test ecx, ecx
je short loc_47a113
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
jne short loc_47a113
push ecx
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
call near ptr _CPool_CVehicle__handleOf
mov edx, eax
loc_47a113:
push 1
mov ecx, edi
mov dword ptr ds:[ScriptParams], edx
call near ptr _ZN14CRunningScript15StoreParametersEs
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A35:
push 5
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov edx, dword ptr ds:[unk_a43c7c]
mov eax, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr ds:[unk_a43c88]
push 1
push ecx
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr ?atHandle@?$CPool@VCVehicle@@@@QAEPAVCVehicle@@I@Z
mov edx, dword ptr ds:[unk_a43c84]
mov ecx, dword ptr [esp + 018h]
push eax
push 0
push edx
mov edx, dword ptr [esp + 028h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CGameLogic9SetUpSkipE7CVectorfbP8CVehicleb
add esp, 01Ch
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A36:
call near ptr _ZN10CGameLogic30IsSkipWaitingForScriptToFadeInEv
mov byte ptr [esp + 010h], al
mov edx, dword ptr [esp + 010h]
push edx
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A37:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov al, byte ptr ds:[ScriptParams]
mov byte ptr ds:[_ZN8CVehicle24ms_forceVehicleLightsOffE], al
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A39:
mov ecx, dword ptr ds:[unk_b6f0dc]
mov dword ptr ds:[ScriptParams], ecx
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript15StoreParametersEs
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A3A:
push 2
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c7c]
imul eax, eax, 0190h
add eax, offset _ZN6CWorld7PlayersE
test ecx, ecx
jge short loc_47a216
imul ecx, ecx, 01Ch
mov edx, offset unk_a44b88
sub edx, ecx
mov ecx, dword ptr [edx]
loc_47a216:
cmp dword ptr [eax + 0A0h], ecx
mov byte ptr [esp + 010h], 0
jne short loc_47a228
mov byte ptr [esp + 010h], 1
loc_47a228:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A3B:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
imul ecx, ecx, 0190h
mov dword ptr [ecx + unk_b7ce38], 0FFFFFFFFh
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A3C:
push 8
lea edx, [esp + 018h]
push edx
mov ecx, edi
call near ptr _ZN14CRunningScript23ReadTextLabelFromScriptEPch
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
push 0
push 0
neg eax
push eax
push 0
lea ecx, [esp + 024h]
push 0
push ecx
call near ptr _ZN14CConversations21SetUpConversationNodeEPcS0_S0_iii
add esp, 018h
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A3D:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
test eax, eax
je short loc_47a2bf
push 05Ah
call near ptr CCheat__ToggleCheat
add esp, 4
xor al, al
jmp near ptr loc_47a6a8
loc_47a2bf:
mov byte ptr ds:[unk_96918a], 0
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A3E:
push 6
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr ds:[unk_a43c84]
mov edx, dword ptr ds:[ScriptParams]
fld dword ptr ds:[unk_a43c88]
mov eax, dword ptr ds:[unk_a43c7c]
mov ecx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
mov edx, dword ptr ds:[unk_a43c8c]
fsub st(0), st(2)
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], eax
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov dword ptr [esp + 030h], ecx
fld dword ptr [esp + 030h]
fsub st(0), st(1)
mov ebp, dword ptr [eax + 8]
test ebp, ebp
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 030h]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
mov dword ptr [esp + 010h], 0FFFFFFFFh
fstp dword ptr [esp + 034h]
fxch st(1)
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
je near ptr loc_47a492
mov ebx, ebp
imul ebx, ebx, 07C4h
nop
loc_47a380:
mov ecx, dword ptr [eax + 4]
mov dl, byte ptr [ecx + ebp*1 - 1]
dec ebp
sub ebx, 07C4h
test dl, dl
js near ptr loc_47a474
mov esi, dword ptr [eax]
add esi, ebx
je near ptr loc_47a474
cmp byte ptr [esi + 0484h], 1
jne near ptr loc_47a474
mov ecx, dword ptr [esi + 01Ch]
test ch, 8
jne near ptr loc_47a474
test byte ptr [esi + 0470h], 8
jne near ptr loc_47a474
push esi
mov ecx, edi
call near ptr _ZN14CRunningScript9IsPedDeadEP4CPed
test al, al
jne near ptr loc_47a46f
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_47a46f
push esi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
jne short loc_47a46f
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_47a3fe
add eax, 030h
jmp short loc_47a401
loc_47a3fe:
lea eax, [esi + 4]
loc_47a401:
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 02Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
fnstsw ax
test ah, 1
jne short loc_47a46f
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_47a46f
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 1
jne short loc_47a46f
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_47a46f
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 1
jne short loc_47a46f
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jnp short loc_47a482
loc_47a46f:
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_47a474:
test ebp, ebp
jne near ptr loc_47a380
mov eax, dword ptr [esp + 010h]
jmp short loc_47a4f9
loc_47a482:
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push esi
call near ptr _CPool_CPed__handleOf
mov dword ptr [esp + 010h], eax
loc_47a492:
mov eax, dword ptr [esp + 010h]
jmp short loc_47a4f9
@@opcode_0A3F:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
test eax, eax
setne cl
mov byte ptr ds:[_ZN10CGameLogic22bScriptCoopGameGoingOnE], cl
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A40:
push 4
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr ds:[unk_a43c84]
push eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 018h], edx
mov edx, ecx
push edx
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
call near ptr _ZN10C3dMarkers15User3dMarkerSetEfffi
add esp, 010h
loc_47a4f9:
push 1
mov ecx, edi
mov dword ptr ds:[ScriptParams], eax
call near ptr _ZN14CRunningScript15StoreParametersEs
loc_47a507:
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A41:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
push edx
call near ptr _ZN10C3dMarkers18User3dMarkerDeleteEi
add esp, 4
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A43:
call near ptr sub_661d30
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A44:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
test eax, eax
setne al
mov byte ptr ds:[_ZN11CTheScripts31bDisplayNonMiniGameHelpMessagesE], al
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A45:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr ds:[ScriptParams]
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_47a58b
fld dword ptr ds:[unk_8d34b0]
xor al, al
fmul st(0), st(1)
fstp dword ptr ds:[unk_8d34ac]
fstp st(0)
jmp near ptr loc_47a6a8
loc_47a58b:
mov ecx, dword ptr ds:[unk_8d34b0]
fstp st(0)
mov dword ptr ds:[unk_8d34ac], ecx
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A46:
push 2
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[unk_a43c7c]
test eax, eax
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
je short loc_47a5ce
xor edx, edx
mov dl, byte ptr ds:[ScriptParams]
push 1
push edx
call near ptr _ZN17CScriptsForBrains31SwitchAllObjectBrainsWithThisIDEab
xor al, al
jmp near ptr loc_47a6a8
loc_47a5ce:
xor eax, eax
mov al, byte ptr ds:[ScriptParams]
push 0
push eax
call near ptr _ZN17CScriptsForBrains31SwitchAllObjectBrainsWithThisIDEab
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A47:
push 1
call near ptr sub_43adb0
add esp, 4
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A48:
push 1
mov ecx, edi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
test eax, eax
setne cl
mov byte ptr ds:[unk_ba677c], cl
xor al, al
jmp near ptr loc_47a6a8
@@opcode_0A4A:
push 0
call near ptr _ZN4CPad6GetPadEi
mov edx, dword ptr ds:[unk_b73424]
push 0
mov dword ptr ds:[ScriptParams], edx
call near ptr _ZN4CPad6GetPadEi
mov eax, dword ptr ds:[unk_b73428]
add esp, 8
push 2
mov ecx, edi
mov dword ptr ds:[unk_a43c7c], eax
call near ptr _ZN14CRunningScript15StoreParametersEs
xor al, al
jmp short loc_47a6a8
@@opcode_0A4B:
mov al, byte ptr ds:[unk_ba6818]
test al, al
mov byte ptr [esp + 010h], 1
jne short loc_47a65c
mov byte ptr [esp + 010h], 0
loc_47a65c:
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp short loc_47a6a8
@@opcode_0A4C:
mov al, byte ptr ds:[_mouseInvertY]
test al, al
mov byte ptr [esp + 010h], 0
je short loc_47a67f
mov byte ptr [esp + 010h], 1
loc_47a67f:
mov edx, dword ptr [esp + 010h]
push edx
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp short loc_47a6a8
@@opcode_0A49:
push 0
mov ecx, edi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
xor al, al
jmp short loc_47a6a8
@@opcode_0A4E:
inc dword ptr ds:[unk_a95190]
@@opcode_0A34:
xor al, al
jmp short loc_47a6a8
def_479DD3:
or al, 0FFh
loc_47a6a8:
mov ecx, dword ptr [esp + 01D4h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 01D0h
ret 4
nop
@@opcode_table_26:
dd offset @@opcode_0A28
dd offset @@opcode_0A29
dd offset @@opcode_0A2A
dd offset @@opcode_0A2B
dd offset @@opcode_0A2C
dd offset @@opcode_0A2D
dd offset @@opcode_0A2E
dd offset @@opcode_0A2F
dd offset @@opcode_0A30
dd offset @@opcode_0A31
dd offset @@opcode_0A32
dd offset @@opcode_0A33
dd offset @@opcode_0A34
dd offset @@opcode_0A35
dd offset @@opcode_0A36
dd offset @@opcode_0A37
dd offset @@opcode_0A34
dd offset @@opcode_0A39
dd offset @@opcode_0A3A
dd offset @@opcode_0A3B
dd offset @@opcode_0A3C
dd offset @@opcode_0A3D
dd offset @@opcode_0A3E
dd offset @@opcode_0A3F
dd offset @@opcode_0A40
dd offset @@opcode_0A41
dd offset @@opcode_0A34
dd offset @@opcode_0A43
dd offset @@opcode_0A44
dd offset @@opcode_0A45
dd offset @@opcode_0A46
dd offset @@opcode_0A47
dd offset @@opcode_0A48
dd offset @@opcode_0A49
dd offset @@opcode_0A4A
dd offset @@opcode_0A4B
dd offset @@opcode_0A4C
dd offset @@opcode_0A49
dd offset @@opcode_0A4E
.text ends
end

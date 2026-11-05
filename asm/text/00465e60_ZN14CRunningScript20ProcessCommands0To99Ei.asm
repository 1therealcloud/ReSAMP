.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPosition:near
extern CRunningScript__SetIP:near
extern ScriptParams:byte
extern TheCamera:byte
extern _Z13CamShakeNoPosP7CCameraf:near
extern _ZN10CPlayerPed14SetupPlayerPedEi:near
extern _ZN10CPlayerPed19DeactivatePlayerPedEi:near
extern _ZN10CPlayerPed19ReactivatePlayerPedEi:near
extern _ZN10CStreaming19RequestSpecialModelEiPKci:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts12pIdleScriptsE:byte
extern _ZN11CTheScripts14StartNewScriptEPh:near
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN11CTheScripts29bAlreadyRunningAMissionScriptE:byte
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN14CRunningScript15AddScriptToListEPPS_:near
extern _ZN14CRunningScript15StoreParametersEs:near
extern _ZN14CRunningScript17CollectParametersEs:near
extern _ZN14CRunningScript17UpdateCompareFlagEh:near
extern _ZN14CRunningScript18ShutdownThisScriptEv:near
extern _ZN14CRunningScript20RemoveScriptFromListEPPS_:near
extern _ZN14CRunningScript26GetPointerToScriptVariableEh:near
extern _ZN14CRunningScript35ReadParametersForNewlyStartedScriptEPS_:near
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _eh_handler_465e60:near
extern txdName:byte
extern unk_858cdc:byte
extern unk_859014:byte
extern unk_8e4cd0:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
public _ZN14CRunningScript20ProcessCommands0To99Ei
public @@opcode_0001
public @@opcode_0002
public @@opcode_0003
public @@opcode_0004
public loc_465f28
public loc_465f3f
public @@opcode_0005
public @@opcode_0006
public @@opcode_0007
public @@opcode_0008
public @@opcode_0009
public loc_465fe4
public loc_465ffe
public @@opcode_000A
public @@opcode_000B
public @@opcode_000C
public @@opcode_000D
public @@opcode_000E
public @@opcode_000F
public @@opcode_0010
public @@opcode_0011
public @@opcode_0012
public @@opcode_0013
public loc_46612d
public @@opcode_0014
public @@opcode_0015
public @@opcode_0016
public @@opcode_0017
public @@opcode_0018
public @@opcode_0019
public @@opcode_001A
public @@opcode_001B
public @@opcode_001C
public loc_4662c4
public loc_4662cd
public loc_4662df
public loc_4662e0
public @@opcode_001D
public @@opcode_001E
public @@opcode_001F
public @@opcode_0020
public loc_466336
public loc_46633b
public @@opcode_0021
public loc_46636e
public loc_466373
public @@opcode_0022
public @@opcode_0023
public @@opcode_0024
public @@opcode_0025
public @@opcode_0026
public @@opcode_0027
public @@opcode_0028
public @@opcode_0029
public @@opcode_002A
public @@opcode_002B
public @@opcode_002C
public @@opcode_002D
public @@opcode_002E
public @@opcode_002F
public loc_4664f1
public loc_4664fa
public @@opcode_0030
public @@opcode_0031
public @@opcode_0032
public @@opcode_0033
public @@opcode_0034
public @@opcode_0035
public loc_4665cf
public loc_4665d6
public @@opcode_0036
public @@opcode_0037
public @@opcode_0038
public @@opcode_0039
public @@opcode_003A
public @@opcode_003B
public @@opcode_003C
public loc_4666b8
public @@opcode_0042
public @@opcode_0043
public @@opcode_0044
public loc_466734
public @@opcode_0045
public loc_466755
public loc_466766
public @@opcode_0046
public loc_466788
public loc_466799
public @@opcode_004D
public @@opcode_004E
public loc_4667ec
public @@opcode_004F
public loc_466834
public @@opcode_0050
public @@opcode_0051
public @@opcode_0052
public @@opcode_0053
public loc_46690e
public loc_466978
public loc_4669fb
public loc_4669fd
public @@opcode_0058
public @@opcode_0059
public @@opcode_005A
public @@opcode_005B
public @@opcode_005C
public @@opcode_005D
public @@opcode_005E
public loc_466b31
public loc_466b3e
public @@opcode_005F
public @@opcode_0060
public @@opcode_0061
public @@opcode_0062
public @@opcode_0063
public @@opcode_0000
public @@opcode_003D
public @@opcode_table_0
.text segment byte public use32 'CODE'
_ZN14CRunningScript20ProcessCommands0To99Ei:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_465e60
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 014h
cmp eax, 063h
push esi
push edi
mov esi, ecx
db 0Fh,087h,0B1h,0Dh,00h,00h ; ja 0x466c3a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x466c50]
dd offset @@opcode_table_0
@@opcode_0001:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
pop edi
mov dword ptr [esi + 0CCh], ecx
mov al, 1
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0002:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
push edx
call near ptr CRunningScript__SetIP
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0003:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
fild dword ptr ds:[ScriptParams]
push ecx
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp]
push offset TheCamera
call near ptr _Z13CamShakeNoPosP7CCameraf
add esp, 8
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0004:
push 2
loc_465f28:
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
loc_465f3f:
mov dword ptr [edi], eax
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0005:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov dword ptr [edi], ecx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0006:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov dword ptr [edi], edx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0007:
push 1
jmp near ptr loc_465f28
@@opcode_0008:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov eax, dword ptr [edi]
add eax, ecx
jmp near ptr loc_465f3f
@@opcode_0009:
push 2
loc_465fe4:
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr ds:[ScriptParams]
fadd dword ptr [edi]
loc_465ffe:
fstp dword ptr [edi]
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_000A:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov eax, dword ptr [edi]
add eax, edx
jmp near ptr loc_465f3f
@@opcode_000B:
push 1
jmp short loc_465fe4
@@opcode_000C:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
sub dword ptr [edi], eax
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_000D:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fsub dword ptr ds:[ScriptParams]
jmp near ptr loc_465ffe
@@opcode_000E:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov eax, dword ptr [edi]
sub eax, ecx
jmp near ptr loc_465f3f
@@opcode_000F:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fsub dword ptr ds:[ScriptParams]
jmp near ptr loc_465ffe
@@opcode_0010:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr [edi]
imul edx, dword ptr ds:[ScriptParams]
mov dword ptr [edi], edx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0011:
push 2
jmp short loc_46612d
@@opcode_0012:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr [edi]
imul eax, dword ptr ds:[ScriptParams]
jmp near ptr loc_465f3f
@@opcode_0013:
push 1
loc_46612d:
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr ds:[ScriptParams]
fmul dword ptr [edi]
jmp near ptr loc_465ffe
@@opcode_0014:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr [edi]
cdq
idiv dword ptr ds:[ScriptParams]
jmp near ptr loc_465f3f
@@opcode_0015:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fdiv dword ptr ds:[ScriptParams]
jmp near ptr loc_465ffe
@@opcode_0016:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr [edi]
cdq
idiv dword ptr ds:[ScriptParams]
jmp near ptr loc_465f3f
@@opcode_0017:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fdiv dword ptr ds:[ScriptParams]
jmp near ptr loc_465ffe
@@opcode_0018:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr [edi]
cmp ecx, edx
setg dl
mov ecx, esi
push edx
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0019:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov ecx, dword ptr ds:[ScriptParams]
mov eax, dword ptr [edi]
cmp eax, ecx
setg cl
push ecx
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_001A:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 2
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edi, dword ptr [eax]
mov edx, dword ptr ds:[ScriptParams]
cmp edx, edi
setg al
mov ecx, esi
push eax
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_001B:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 1
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr ds:[ScriptParams]
cmp ecx, edx
setg dl
mov ecx, esi
push edx
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_001C:
push 2
loc_4662c4:
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
loc_4662cd:
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr [edi]
cmp ecx, edx
setg dl
loc_4662df:
push edx
loc_4662e0:
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_001D:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
jmp short loc_4662cd
@@opcode_001E:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
jmp short loc_4662cd
@@opcode_001F:
push 1
jmp short loc_4662c4
@@opcode_0020:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
loc_466336:
fnstsw ax
test ah, 041h
loc_46633b:
mov byte ptr [esp + 02Ch], 1
je near ptr loc_466766
mov byte ptr [esp + 02Ch], 0
mov eax, dword ptr [esp + 02Ch]
push eax
jmp short loc_4662e0
@@opcode_0021:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
loc_46636e:
fnstsw ax
test ah, 041h
loc_466373:
mov byte ptr [esp + 02Ch], 1
je near ptr loc_466799
mov byte ptr [esp + 02Ch], 0
mov ecx, dword ptr [esp + 02Ch]
push ecx
jmp near ptr loc_4662e0
@@opcode_0022:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 2
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr ds:[ScriptParams]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
jmp near ptr loc_4665d6
@@opcode_0023:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 1
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr ds:[ScriptParams]
fcomp dword ptr [eax]
jmp near ptr loc_466336
@@opcode_0024:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
jmp short loc_46636e
@@opcode_0025:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
fnstsw ax
test ah, 041h
jmp near ptr loc_4665d6
@@opcode_0026:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
jmp near ptr loc_466336
@@opcode_0027:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
jmp near ptr loc_46636e
@@opcode_0028:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr [edi]
cmp edx, dword ptr ds:[ScriptParams]
setge al
push eax
jmp near ptr loc_4662e0
@@opcode_0029:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr [edi]
cmp ecx, edx
setge dl
jmp near ptr loc_4662df
@@opcode_002A:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 2
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr ds:[ScriptParams]
cmp ecx, edx
setge dl
jmp near ptr loc_4662df
@@opcode_002B:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 1
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr ds:[ScriptParams]
cmp ecx, edx
setge dl
jmp near ptr loc_4662df
@@opcode_002C:
push 2
jmp short loc_4664f1
@@opcode_002D:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
jmp short loc_4664fa
@@opcode_002E:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
jmp short loc_4664fa
@@opcode_002F:
push 1
loc_4664f1:
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
loc_4664fa:
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr [edi]
cmp ecx, edx
setge dl
jmp near ptr loc_4662df
@@opcode_0030:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
fnstsw ax
test ah, 1
jmp near ptr loc_46633b
@@opcode_0031:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
fnstsw ax
test ah, 1
jmp near ptr loc_466373
@@opcode_0032:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 2
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr ds:[ScriptParams]
jmp short loc_4665cf
@@opcode_0033:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
push 1
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr ds:[ScriptParams]
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jmp near ptr loc_46633b
@@opcode_0034:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jmp near ptr loc_466373
@@opcode_0035:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
loc_4665cf:
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
loc_4665d6:
mov byte ptr [esp + 02Ch], 1
je near ptr loc_466734
mov byte ptr [esp + 02Ch], 0
mov edx, dword ptr [esp + 02Ch]
jmp near ptr loc_4662df
@@opcode_0036:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jmp near ptr loc_46633b
@@opcode_0037:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
fnstsw ax
test ah, 1
jmp near ptr loc_466373
@@opcode_0038:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr [edi]
cmp edx, dword ptr ds:[ScriptParams]
sete al
push eax
jmp near ptr loc_4662e0
@@opcode_0039:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
mov edx, dword ptr ds:[ScriptParams]
mov ecx, dword ptr [edi]
cmp ecx, edx
sete dl
jmp near ptr loc_4662df
@@opcode_003A:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
jmp short loc_4666b8
@@opcode_003B:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr [edi]
cmp ecx, edx
sete dl
jmp near ptr loc_4662df
@@opcode_003C:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
loc_4666b8:
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
mov ecx, dword ptr [edi]
cmp ecx, edx
sete dl
jmp near ptr loc_4662df
@@opcode_0042:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
jmp short loc_466755
@@opcode_0043:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript17CollectParametersEs
fld dword ptr [edi]
fcomp dword ptr ds:[ScriptParams]
jmp short loc_466788
@@opcode_0044:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
mov byte ptr [esp + 02Ch], 1
fnstsw ax
test ah, 044h
jnp short loc_466734
mov byte ptr [esp + 02Ch], 0
loc_466734:
mov edx, dword ptr [esp + 02Ch]
jmp near ptr loc_4662df
@@opcode_0045:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
loc_466755:
fnstsw ax
mov byte ptr [esp + 02Ch], 1
test ah, 044h
jnp short loc_466766
mov byte ptr [esp + 02Ch], 0
loc_466766:
mov eax, dword ptr [esp + 02Ch]
push eax
jmp near ptr loc_4662e0
@@opcode_0046:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fcomp dword ptr [eax]
loc_466788:
fnstsw ax
mov byte ptr [esp + 02Ch], 1
test ah, 044h
jnp short loc_466799
mov byte ptr [esp + 02Ch], 0
loc_466799:
mov ecx, dword ptr [esp + 02Ch]
push ecx
jmp near ptr loc_4662e0
@@opcode_004D:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov al, byte ptr [esi + 0C5h]
test al, al
jne near ptr loc_466b3e
mov edx, dword ptr ds:[ScriptParams]
push edx
call near ptr CRunningScript__SetIP
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_004E:
mov al, byte ptr [esi + 0DCh]
test al, al
je short loc_4667ec
mov byte ptr ds:[_ZN11CTheScripts29bAlreadyRunningAMissionScriptE], 0
loc_4667ec:
push offset _ZN11CTheScripts14pActiveScriptsE
mov ecx, esi
call near ptr _ZN14CRunningScript20RemoveScriptFromListEPPS_
push offset _ZN11CTheScripts12pIdleScriptsE
mov ecx, esi
call near ptr _ZN14CRunningScript15AddScriptToListEPPS_
call near ptr _ZN14CRunningScript18ShutdownThisScriptEv
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_004F:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
test eax, eax
jge short loc_466834
mov eax, dword ptr [esp + 02Ch]
loc_466834:
lea eax, [eax + _ZN11CTheScripts11ScriptSpaceE]
push eax
call near ptr _ZN11CTheScripts14StartNewScriptEPh
add esp, 4
push eax
mov ecx, esi
call near ptr _ZN14CRunningScript35ReadParametersForNewlyStartedScriptEPS_
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0050:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
movzx ecx, word ptr [esi + 038h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [esi + ecx*4 + 018h], edx
inc word ptr [esi + 038h]
mov eax, dword ptr ds:[ScriptParams]
push eax
mov ecx, esi
call near ptr CRunningScript__SetIP
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0051:
dec word ptr [esi + 038h]
movzx ecx, word ptr [esi + 038h]
mov edx, dword ptr [esi + ecx*4 + 018h]
pop edi
mov dword ptr [esi + 014h], edx
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0052:
push 6
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0053:
push ebx
push ebp
push 4
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
cmp byte ptr ds:[unk_8e4cd0], 1
mov ebx, dword ptr ds:[ScriptParams]
je short loc_46690e
push 01Ah
push offset txdName
push 0
call near ptr _ZN10CStreaming19RequestSpecialModelEiPKci
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 010h
loc_46690e:
push ebx
call near ptr _ZN10CPlayerPed14SetupPlayerPedEi
mov eax, ebx
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
add esp, 4
lea edi, [eax + _ZN6CWorld7PlayersE]
push 2
call near ptr _ZN4CPed16SetCharCreatedByEh
push ebx
call near ptr _ZN10CPlayerPed19DeactivatePlayerPedEi
fld dword ptr ds:[unk_a43c84]
mov ecx, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[unk_a43c80]
fst dword ptr [esp + 038h]
fcomp dword ptr ds:[unk_859014]
add esp, 4
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], edx
mov ebp, ecx
fnstsw ax
test ah, 041h
jp short loc_466978
mov eax, edx
push eax
push ebp
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 03Ch]
add esp, 8
loc_466978:
mov ecx, dword ptr [edi]
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 034h]
mov edx, dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [edi]
push edx
push ebp
call near ptr CPlaceable__SetPosition
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edi]
mov dword ptr [esp + 01Ch], ecx
push eax
lea ecx, [esp + 01Ch]
push ecx
mov dword ptr [esp + 028h], edx
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
push ebx
call near ptr _ZN10CPlayerPed19ReactivatePlayerPedEi
add esp, 0Ch
push 1
mov ecx, esi
mov dword ptr ds:[ScriptParams], ebx
call near ptr _ZN14CRunningScript15StoreParametersEs
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
pop ebp
mov dword ptr [esp + 028h], 0
pop ebx
je short loc_4669fb
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
jmp short loc_4669fd
loc_4669fb:
xor eax, eax
loc_4669fd:
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0058:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
jmp near ptr loc_466b31
@@opcode_0059:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fadd dword ptr [eax]
xor al, al
fstp dword ptr [edi]
pop edi
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005A:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov ecx, dword ptr [eax]
add dword ptr [edi], ecx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005B:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fadd dword ptr [eax]
xor al, al
fstp dword ptr [edi]
pop edi
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005C:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
add dword ptr [edi], edx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005D:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fadd dword ptr [eax]
xor al, al
fstp dword ptr [edi]
pop edi
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005E:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
loc_466b31:
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov eax, dword ptr [eax]
add dword ptr [edi], eax
loc_466b3e:
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_005F:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [eax]
fadd dword ptr [edi]
xor al, al
fstp dword ptr [edi]
pop edi
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0060:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov ecx, dword ptr [eax]
sub dword ptr [edi], ecx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0061:
push 2
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 2
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fsub dword ptr [eax]
xor al, al
fstp dword ptr [edi]
pop edi
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0062:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
mov edx, dword ptr [eax]
sub dword ptr [edi], edx
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_0063:
push 1
mov ecx, esi
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
push 1
mov ecx, esi
mov edi, eax
call near ptr _ZN14CRunningScript26GetPointerToScriptVariableEh
fld dword ptr [edi]
fsub dword ptr [eax]
fstp dword ptr [edi]
@@opcode_0000:
pop edi
xor al, al
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
@@opcode_003D:
mov ecx, dword ptr [esp + 01Ch]
pop edi
or al, 0FFh
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
nop
@@opcode_table_0:
dd offset @@opcode_0000
dd offset @@opcode_0001
dd offset @@opcode_0002
dd offset @@opcode_0003
dd offset @@opcode_0004
dd offset @@opcode_0005
dd offset @@opcode_0006
dd offset @@opcode_0007
dd offset @@opcode_0008
dd offset @@opcode_0009
dd offset @@opcode_000A
dd offset @@opcode_000B
dd offset @@opcode_000C
dd offset @@opcode_000D
dd offset @@opcode_000E
dd offset @@opcode_000F
dd offset @@opcode_0010
dd offset @@opcode_0011
dd offset @@opcode_0012
dd offset @@opcode_0013
dd offset @@opcode_0014
dd offset @@opcode_0015
dd offset @@opcode_0016
dd offset @@opcode_0017
dd offset @@opcode_0018
dd offset @@opcode_0019
dd offset @@opcode_001A
dd offset @@opcode_001B
dd offset @@opcode_001C
dd offset @@opcode_001D
dd offset @@opcode_001E
dd offset @@opcode_001F
dd offset @@opcode_0020
dd offset @@opcode_0021
dd offset @@opcode_0022
dd offset @@opcode_0023
dd offset @@opcode_0024
dd offset @@opcode_0025
dd offset @@opcode_0026
dd offset @@opcode_0027
dd offset @@opcode_0028
dd offset @@opcode_0029
dd offset @@opcode_002A
dd offset @@opcode_002B
dd offset @@opcode_002C
dd offset @@opcode_002D
dd offset @@opcode_002E
dd offset @@opcode_002F
dd offset @@opcode_0030
dd offset @@opcode_0031
dd offset @@opcode_0032
dd offset @@opcode_0033
dd offset @@opcode_0034
dd offset @@opcode_0035
dd offset @@opcode_0036
dd offset @@opcode_0037
dd offset @@opcode_0038
dd offset @@opcode_0039
dd offset @@opcode_003A
dd offset @@opcode_003B
dd offset @@opcode_003C
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_0042
dd offset @@opcode_0043
dd offset @@opcode_0044
dd offset @@opcode_0045
dd offset @@opcode_0046
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_004D
dd offset @@opcode_004E
dd offset @@opcode_004F
dd offset @@opcode_0050
dd offset @@opcode_0051
dd offset @@opcode_0052
dd offset @@opcode_0053
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_003D
dd offset @@opcode_0058
dd offset @@opcode_0059
dd offset @@opcode_005A
dd offset @@opcode_005B
dd offset @@opcode_005C
dd offset @@opcode_005D
dd offset @@opcode_005E
dd offset @@opcode_005F
dd offset @@opcode_0060
dd offset @@opcode_0061
dd offset @@opcode_0062
dd offset @@opcode_0063
.text ends
end

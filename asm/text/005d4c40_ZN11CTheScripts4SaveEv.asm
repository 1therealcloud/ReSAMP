.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts14MainScriptSizeE:byte
extern _ZN11CTheScripts14OnAMissionFlagE:byte
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts17BuildingSwapArrayE:byte
extern _ZN11CTheScripts21LastMissionPassedTimeE:byte
extern _ZN11CTheScripts22NumberOfMissionScriptsE:byte
extern _ZN11CTheScripts22bUsingAMultiScriptFileE:byte
extern _ZN11CTheScripts24InvisibilitySettingArrayE:byte
extern _ZN11CTheScripts24LargestMissionScriptSizeE:byte
extern _ZN11CTheScripts24ScriptAttachedAnimGroupsE:byte
extern _ZN11CTheScripts24ScriptConnectLodsObjectsE:byte
extern _ZN11CTheScripts24bPlayerHasMetDebbieHarryE:byte
extern _ZN11CTheScripts25GetScriptIndexFromPointerEP14CRunningScript:near
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
extern _ZN11CTheScripts31NumberOfExclusiveMissionScriptsE:byte
extern _ZN11CTheScripts42LargestNumberOfMissionScriptLocalVariablesE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern unk_a44a34:byte
extern unk_a44a38:byte
extern unk_a49963:byte
public _ZN11CTheScripts4SaveEv
public loc_5d4c92
public loc_5d4caf
public loc_5d4cd0
public loc_5d4d00
public loc_5d4d37
public loc_5d4d3f
public loc_5d4d84
public loc_5d4db6
public loc_5d4dd0
public loc_5d4de2
public loc_5d4e00
public loc_5d4e08
public loc_5d4e36
public loc_5d4e50
public loc_5d4e70
public loc_5d4ee5
public loc_5d4efb
public loc_5d4f01
public loc_5d4f20
public loc_5d4f30
public loc_5d4f86
public loc_5d4f92
public loc_5d4f9b
public loc_5d4fb0
.text segment byte public use32 'CODE'
_ZN11CTheScripts4SaveEv:
sub esp, 01Ch
mov eax, dword ptr ds:[unk_a49963]
push ebx
push ebp
push esi
push edi
mov ebx, 4
lea ecx, [esp + 020h]
push ebx
push ecx
mov dword ptr [esp + 028h], eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov ecx, dword ptr [esp + 028h]
add esp, 8
xor edi, edi
cmp ecx, 0C800h
mov ebp, ecx
jle short loc_5d4caf
lea edx, [ecx - 0C801h]
mov eax, 051EB851Fh
mul edx
mov esi, edx
shr esi, 0Eh
inc esi
mov eax, esi
imul eax, eax, 0C800h
sub ecx, eax
mov ebp, ecx
loc_5d4c92:
lea ecx, [edi + _ZN11CTheScripts11ScriptSpaceE]
push 0C800h
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add edi, 0C800h
dec esi
jne short loc_5d4c92
loc_5d4caf:
lea edx, [edi + _ZN11CTheScripts11ScriptSpaceE]
push ebp
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
mov esi, offset _ZN11CTheScripts16ScriptsForBrainsE
mov edi, 046h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d4cd0:
push 014h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 014h
dec edi
jne short loc_5d4cd0
push ebx
push offset _ZN11CTheScripts14OnAMissionFlagE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push ebx
push offset _ZN11CTheScripts21LastMissionPassedTimeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
xor ebp, ebp
xor esi, esi
mov edi, edi
loc_5d4d00:
mov eax, dword ptr [esi + _ZN11CTheScripts17BuildingSwapArrayE]
cmp eax, ebp
je short loc_5d4d37
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov dword ptr [esp + 010h], 2
sub eax, dword ptr [ecx]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
lea ecx, [edx + eax*1 + 1]
mov dword ptr [esp + 024h], ecx
jmp short loc_5d4d3f
loc_5d4d37:
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 024h], ebp
loc_5d4d3f:
lea edx, [esp + 010h]
push ebx
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esp + 02Ch]
push ebx
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esi + unk_a44a34]
push ebx
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea edx, [esi + unk_a44a38]
push ebx
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esi, 0Ch
add esp, 020h
cmp esi, 012Ch
jb short loc_5d4d00
xor esi, esi
mov edi, 3
loc_5d4d84:
mov eax, dword ptr [esi + _ZN11CTheScripts24InvisibilitySettingArrayE]
cmp eax, ebp
je short loc_5d4e00
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 1
jne short loc_5d4db6
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov dword ptr [esp + 010h], 2
sub eax, dword ptr [ecx]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
jmp short loc_5d4dd0
loc_5d4db6:
cmp cl, 4
jne short loc_5d4de2
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov dword ptr [esp + 010h], edi
sub eax, dword ptr [edx]
mov ecx, eax
mov eax, 013E22CBDh
imul ecx
loc_5d4dd0:
sar edx, 5
mov eax, edx
shr eax, 01Fh
lea ecx, [edx + eax*1 + 1]
mov dword ptr [esp + 014h], ecx
jmp short loc_5d4e08
loc_5d4de2:
cmp cl, 5
jne short loc_5d4e08
mov edx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
mov dword ptr [esp + 010h], ebx
sub eax, dword ptr [edx]
mov ecx, eax
mov eax, 092492493h
imul ecx
add edx, ecx
jmp short loc_5d4dd0
loc_5d4e00:
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], ebp
loc_5d4e08:
lea edx, [esp + 010h]
push ebx
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esp + 01Ch]
push ebx
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esi, ebx
add esp, 010h
cmp esi, 050h
jb near ptr loc_5d4d84
mov esi, offset _ZN11CTheScripts28VehicleModelsBlockedByScriptE
mov edi, 014h
loc_5d4e36:
push ebx
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, ebx
dec edi
jne short loc_5d4e36
mov esi, offset _ZN11CTheScripts24ScriptConnectLodsObjectsE
mov edi, 0Ah
nop
loc_5d4e50:
push 8
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 8
dec edi
jne short loc_5d4e50
mov esi, offset _ZN11CTheScripts24ScriptAttachedAnimGroupsE
mov edi, 8
jmp short loc_5d4e70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d4e70:
push 014h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 014h
dec edi
jne short loc_5d4e70
push 1
push offset _ZN11CTheScripts22bUsingAMultiScriptFileE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN11CTheScripts24bPlayerHasMetDebbieHarryE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push ebx
push offset _ZN11CTheScripts14MainScriptSizeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push ebx
push offset _ZN11CTheScripts24LargestMissionScriptSizeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
push offset _ZN11CTheScripts22NumberOfMissionScriptsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
push offset _ZN11CTheScripts31NumberOfExclusiveMissionScriptsE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push ebx
push offset _ZN11CTheScripts42LargestNumberOfMissionScriptLocalVariablesE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
add esp, 038h
or bl, 0FFh
test eax, eax
mov dword ptr [esp + 01Ch], ebp
je short loc_5d4f01
loc_5d4ee5:
mov cl, byte ptr [eax + 0C7h]
test cl, cl
jne short loc_5d4efb
cmp byte ptr [eax + 0C9h], bl
jne short loc_5d4efb
inc dword ptr [esp + 01Ch]
loc_5d4efb:
mov eax, dword ptr [eax]
test eax, eax
jne short loc_5d4ee5
loc_5d4f01:
lea ecx, [esp + 01Ch]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov esi, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
mov eax, dword ptr [esi]
add esp, 8
test eax, eax
je short loc_5d4f30
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d4f20:
mov esi, eax
mov eax, dword ptr [esi]
test eax, eax
jne short loc_5d4f20
jmp short loc_5d4f30
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d4f30:
mov al, byte ptr [esi + 0C7h]
test al, al
jne short loc_5d4fb0
cmp byte ptr [esi + 0C9h], bl
jne short loc_5d4fb0
push esi
call near ptr _ZN11CTheScripts25GetScriptIndexFromPointerEP14CRunningScript
lea edx, [esp + 02Ch]
push 2
push edx
mov dword ptr [esp + 034h], eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 0E0h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 02Ch]
sub eax, offset _ZN11CTheScripts11ScriptSpaceE
push 4
push ecx
mov dword ptr [esp + 034h], eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 01Ch
lea edi, [esi + 018h]
mov ebp, 8
loc_5d4f86:
mov eax, dword ptr [edi]
test eax, eax
jne short loc_5d4f92
mov dword ptr [esp + 018h], eax
jmp short loc_5d4f9b
loc_5d4f92:
sub eax, offset _ZN11CTheScripts11ScriptSpaceE
mov dword ptr [esp + 018h], eax
loc_5d4f9b:
lea edx, [esp + 018h]
push 4
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add edi, 4
dec ebp
jne short loc_5d4f86
loc_5d4fb0:
mov esi, dword ptr [esi + 4]
test esi, esi
jne near ptr loc_5d4f30
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

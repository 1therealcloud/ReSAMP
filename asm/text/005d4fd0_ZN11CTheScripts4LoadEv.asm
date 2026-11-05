.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts14OnAMissionFlagE:byte
extern _ZN11CTheScripts14StartNewScriptEPht:near
extern _ZN11CTheScripts14pActiveScriptsE:byte
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts17BuildingSwapArrayE:byte
extern _ZN11CTheScripts21LastMissionPassedTimeE:byte
extern _ZN11CTheScripts22bUsingAMultiScriptFileE:byte
extern _ZN11CTheScripts24InvisibilitySettingArrayE:byte
extern _ZN11CTheScripts24ScriptAttachedAnimGroupsE:byte
extern _ZN11CTheScripts24ScriptConnectLodsObjectsE:byte
extern _ZN11CTheScripts24bPlayerHasMetDebbieHarryE:byte
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
extern _ZN11CTheScripts32ScriptAttachAnimGroupToCharModelEiPc:near
extern _ZN11CTheScripts4InitEv:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN9CBuilding19ReplaceWithNewModelEi:near
extern unk_a44a34:byte
extern unk_a44a38:byte
public _ZN11CTheScripts4LoadEv
public loc_5d5020
public loc_5d503d
public loc_5d5057
public loc_5d5085
public loc_5d50ec
public loc_5d50fb
public loc_5d5101
public loc_5d5107
public loc_5d512d
public loc_5d5148
public loc_5d5173
public loc_5d517b
public loc_5d5181
public loc_5d519d
public loc_5d51b9
public loc_5d51c1
public loc_5d51dd
public loc_5d51e0
public loc_5d51e2
public loc_5d51e8
public loc_5d51fe
public loc_5d5214
public loc_5d5230
public loc_5d5250
public loc_5d526f
public loc_5d52e0
public loc_5d52ef
public loc_5d5310
public loc_5d5363
public loc_5d537e
public loc_5d5386
public loc_5d5399
public loc_5d53a4
.text segment byte public use32 'CODE'
_ZN11CTheScripts4LoadEv:
sub esp, 024h
push ebx
push ebp
push esi
push edi
call near ptr _ZN11CTheScripts4InitEv
lea eax, [esp + 02Ch]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov ecx, dword ptr [esp + 034h]
add esp, 8
xor ebp, ebp
xor edi, edi
cmp ecx, 0C800h
mov ebx, ecx
jle short loc_5d503d
lea edx, [ecx - 0C801h]
mov eax, 051EB851Fh
mul edx
mov esi, edx
shr esi, 0Eh
inc esi
mov eax, esi
imul eax, eax, 0C800h
sub ecx, eax
mov ebx, ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d5020:
lea ecx, [edi + _ZN11CTheScripts11ScriptSpaceE]
push 0C800h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add edi, 0C800h
dec esi
jne short loc_5d5020
loc_5d503d:
lea edx, [edi + _ZN11CTheScripts11ScriptSpaceE]
push ebx
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
mov esi, offset _ZN11CTheScripts16ScriptsForBrainsE
mov edi, 046h
loc_5d5057:
push 014h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 014h
dec edi
jne short loc_5d5057
push 4
push offset _ZN11CTheScripts14OnAMissionFlagE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push offset _ZN11CTheScripts21LastMissionPassedTimeE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
xor esi, esi
loc_5d5085:
lea eax, [esp + 020h]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 024h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ebx, [esi + unk_a44a34]
push 4
push ebx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esi + unk_a44a38]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 040h]
add esp, 020h
sub eax, ebp
je short loc_5d5101
dec eax
je short loc_5d50fb
dec eax
jne short loc_5d5107
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
dec eax
mov dword ptr [esp + 01Ch], eax
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_5d50ec
xor eax, eax
mov dword ptr [esi + _ZN11CTheScripts17BuildingSwapArrayE], eax
jmp short loc_5d5107
loc_5d50ec:
mov edx, dword ptr [ecx]
imul eax, eax, 038h
add eax, edx
mov dword ptr [esi + _ZN11CTheScripts17BuildingSwapArrayE], eax
jmp short loc_5d5107
loc_5d50fb:
dec dword ptr [esp + 01Ch]
jmp short loc_5d5107
loc_5d5101:
mov dword ptr [esi + _ZN11CTheScripts17BuildingSwapArrayE], ebp
loc_5d5107:
mov edi, dword ptr [esi + _ZN11CTheScripts17BuildingSwapArrayE]
cmp edi, ebp
je short loc_5d512d
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [ebx]
add esp, 4
push eax
mov ecx, edi
call near ptr _ZN9CBuilding19ReplaceWithNewModelEi
push edi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_5d512d:
add esi, 0Ch
cmp esi, 012Ch
jb near ptr loc_5d5085
xor esi, esi
mov ebx, 0FFFFFF7Fh
mov edi, 0FFFFFFFEh
loc_5d5148:
lea ecx, [esp + 020h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 01Ch]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 030h]
add esp, 010h
cmp eax, 4
db 077h,07Ch ; ja 0x5d51e8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5d53a4]
dd offset loc_5d53a4
loc_5d5173:
mov dword ptr [esi + _ZN11CTheScripts24InvisibilitySettingArrayE], ebp
jmp short loc_5d51e8
loc_5d517b:
dec dword ptr [esp + 014h]
jmp short loc_5d51e8
loc_5d5181:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
dec eax
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_5d51dd
xor eax, eax
jmp short loc_5d51e2
loc_5d519d:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
dec eax
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_5d51b9
xor eax, eax
jmp short loc_5d51e2
loc_5d51b9:
imul eax, eax, 019Ch
jmp short loc_5d51e0
loc_5d51c1:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
dec eax
mov dword ptr [esp + 014h], eax
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_5d51dd
xor eax, eax
jmp short loc_5d51e2
loc_5d51dd:
imul eax, eax, 038h
loc_5d51e0:
add eax, dword ptr [ecx]
loc_5d51e2:
mov dword ptr [esi + _ZN11CTheScripts24InvisibilitySettingArrayE], eax
loc_5d51e8:
mov eax, dword ptr [esi + _ZN11CTheScripts24InvisibilitySettingArrayE]
cmp eax, ebp
je short loc_5d51fe
and dword ptr [eax + 01Ch], ebx
mov eax, dword ptr [esi + _ZN11CTheScripts24InvisibilitySettingArrayE]
and dword ptr [eax + 01Ch], edi
loc_5d51fe:
add esi, 4
cmp esi, 050h
db 0Fh,082h,03Eh,0FFh,0FFh,0FFh ; jb 0x5d5148
mov esi, offset _ZN11CTheScripts28VehicleModelsBlockedByScriptE
mov edi, 014h
loc_5d5214:
push 4
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 4
dec edi
jne short loc_5d5214
mov esi, offset _ZN11CTheScripts24ScriptConnectLodsObjectsE
mov edi, 0Ah
nop
loc_5d5230:
push 8
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 8
dec edi
jne short loc_5d5230
mov esi, offset _ZN11CTheScripts24ScriptAttachedAnimGroupsE
mov edi, 8
jmp short loc_5d5250
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d5250:
push 014h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esi]
add esp, 8
cmp eax, -1
je short loc_5d526f
lea ecx, [esi + 4]
push ecx
push eax
call near ptr _ZN11CTheScripts32ScriptAttachAnimGroupToCharModelEiPc
add esp, 8
loc_5d526f:
add esi, 014h
dec edi
jne short loc_5d5250
push 1
push offset _ZN11CTheScripts22bUsingAMultiScriptFileE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN11CTheScripts24bPlayerHasMetDebbieHarryE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 038h]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea eax, [esp + 040h]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 030h]
push 2
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 038h]
push 2
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea eax, [esp + 058h]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN11CTheScripts14pActiveScriptsE]
add esp, 038h
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je short loc_5d52ef
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d52e0:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [eax]
inc edx
cmp eax, ebp
mov dword ptr [esp + 018h], edx
jne short loc_5d52e0
loc_5d52ef:
lea ecx, [esp + 018h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 020h]
add esp, 8
test eax, eax
jbe near ptr loc_5d5399
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d5310:
lea edx, [esp + 030h]
push 2
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 038h]
push eax
push 0
call near ptr _ZN11CTheScripts14StartNewScriptEPht
mov esi, eax
mov edi, dword ptr [esi]
mov ebx, dword ptr [esi + 4]
push 0E0h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 03Ch]
push 4
push ecx
mov dword ptr [esi], edi
mov dword ptr [esi + 4], ebx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov edx, dword ptr [esp + 044h]
lea eax, [edx + _ZN11CTheScripts11ScriptSpaceE]
add esp, 020h
mov dword ptr [esi + 014h], eax
add esi, 018h
mov edi, 8
loc_5d5363:
lea ecx, [esp + 024h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 02Ch]
add esp, 8
test eax, eax
jne short loc_5d537e
mov dword ptr [esi], eax
jmp short loc_5d5386
loc_5d537e:
lea edx, [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [esi], edx
loc_5d5386:
add esi, 4
dec edi
jne short loc_5d5363
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebp, eax
jb near ptr loc_5d5310
loc_5d5399:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d53a4:
dd offset loc_5d5173
dd offset loc_5d517b
dd offset loc_5d5181
dd offset loc_5d519d
dd offset loc_5d51c1
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end

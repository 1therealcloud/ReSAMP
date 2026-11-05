.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_HandGesture__constructor:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_696f90:near
extern aTaskinvdeadped:byte
extern g_ikChainMan:byte
extern sub_696ee0:near
extern unk_86fc78:byte
extern unk_86fc84:byte
extern unk_86fc88:byte
public sub_696f90
public loc_697016
public loc_697054
public loc_697085
public loc_697087
public loc_6970c7
public loc_6970ff
public loc_697116
public loc_697141
public loc_697189
public loc_69718b
public loc_69718d
.text segment byte public use32 'CODE'
sub_696f90:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_696f90
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
xor esi, esi
cmp eax, 0386h
push edi
mov edi, ecx
jg near ptr loc_6970ff
je near ptr loc_6970c7
cmp eax, 0CBh
je near ptr loc_697054
cmp eax, 0190h
je short loc_697016
cmp eax, 0384h
jne near ptr loc_69718d
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je near ptr loc_697189
mov ecx, dword ptr ds:[unk_86fc78]
push esi
push esi
push ecx
add edi, 02Ch
push edi
push 4
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp near ptr loc_69718b
loc_697016:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je near ptr loc_697189
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edx + 04D4h]
push 0
push 040800000h
push 4
push ecx
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp near ptr loc_69718b
loc_697054:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_697085
push 041000000h
push 0
push 0
push 03E8h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_697087
loc_697085:
xor eax, eax
loc_697087:
mov edx, dword ptr [edi + 0Ch]
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push 03E8h
mov esi, eax
mov eax, dword ptr [esp + 03Ch]
push edx
push eax
push offset aTaskinvdeadped
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
jmp near ptr loc_69718d
loc_6970c7:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_697189
mov ecx, dword ptr [edi + 028h]
push 03E4CCCCDh
push 03F000000h
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
jmp near ptr loc_69718b
loc_6970ff:
sub eax, 0387h
je short loc_697141
sub eax, 0133h
je short loc_697116
sub eax, 05Ch
jne short loc_69718d
xor esi, esi
jmp short loc_69718d
loc_697116:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_697189
mov edx, dword ptr [edi + 0Ch]
push 0
push -1
push edx
mov ecx, eax
call near ptr CTask_HandGesture__constructor
jmp short loc_69718b
loc_697141:
mov eax, dword ptr [esp + 01Ch]
lea esi, [edi + 01Ch]
push esi
push eax
mov ecx, edi
call near ptr sub_696ee0
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_697189
mov ecx, dword ptr ds:[unk_86fc88]
mov edx, dword ptr ds:[unk_86fc84]
push 0
push 0
push ecx
push edx
push esi
push 6
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
jmp short loc_69718b
loc_697189:
xor eax, eax
loc_69718b:
mov esi, eax
loc_69718d:
mov ecx, dword ptr [esp + 8]
pop edi
mov eax, esi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

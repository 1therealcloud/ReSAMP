.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN18CTaskComplexWanderC2Eih:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexPolicePursuitC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _eh_handler_68c9e0:near
extern _rand:near
extern random:near
extern sub_41c9d0:near
extern sub_41caa0:near
extern unk_858c94:byte
public sub_68c9e0
public loc_68ca76
public loc_68caae
public loc_68caed
public loc_68cb3f
public loc_68cb71
public loc_68cbcf
public loc_68cc0d
public loc_68cc2c
public loc_68cc66
public loc_68cc6b
public loc_68cc9a
public loc_68cc9c
public loc_68ccba
public loc_68ccdd
public loc_68ccdf
.text segment byte public use32 'CODE'
sub_68c9e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_68c9e0
push eax
mov eax, dword ptr [esp + 010h]
cmp eax, 02C5h
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
push edi
mov esi, ecx
jg near ptr loc_68cb71
je near ptr loc_68cb3f
cmp eax, 02BDh
jg near ptr loc_68caed
je near ptr loc_68caae
cmp eax, 0CBh
je short loc_68ca76
cmp eax, 02BCh
jne near ptr loc_68ccdd
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + 047Ch]
push 6
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je near ptr loc_68ccdd
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp near ptr loc_68ccdf
loc_68ca76:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr loc_68ccdd
push 041000000h
push 0
push 1
push 03E8h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_68ccdf
loc_68caae:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [edx + 047Ch]
push 6
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr loc_68ccdd
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
jmp near ptr loc_68ccdf
loc_68caed:
cmp eax, 02C0h
jne near ptr loc_68ccdd
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [edx + 047Ch]
push 1
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je near ptr loc_68ccdd
mov ecx, dword ptr [esi + 0Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp near ptr loc_68ccdf
loc_68cb3f:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr loc_68ccdd
mov edx, dword ptr [esi + 0Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp near ptr loc_68ccdf
loc_68cb71:
cmp eax, 044Fh
jg near ptr loc_68ccdd
je near ptr loc_68ccba
cmp eax, 02D4h
je short loc_68cbcf
cmp eax, 0390h
jne near ptr loc_68ccdd
push 050h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
test esi, esi
mov dword ptr [esp + 018h], 7
je near ptr loc_68ccdd
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eih
jmp near ptr loc_68ccdf
loc_68cbcf:
mov ecx, dword ptr [esi + 014h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov edi, 0100h
je short loc_68cc2c
mov eax, dword ptr [esi + 014h]
test dword ptr [eax + 046Ch], edi
je short loc_68cc0d
call near ptr sub_41c9d0
mov ecx, dword ptr [esi + 0Ch]
push ecx
movsx ebx, al
call near ptr sub_41caa0
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
add esp, 4
fstp dword ptr [esp + 024h]
jmp short loc_68cc6b
loc_68cc0d:
mov edx, dword ptr [esi + 0Ch]
push edx
mov ebx, 02Bh
call near ptr sub_41caa0
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
add esp, 4
fstp dword ptr [esp + 024h]
jmp short loc_68cc6b
loc_68cc2c:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0384h]
fld dword ptr [ecx + 088h]
mov edx, dword ptr [esi + 014h]
fmul dword ptr ds:[unk_858c94]
mov eax, dword ptr [edx + 046Ch]
db 085h,0C7h ; test edi, eax
fstp dword ptr [esp + 024h]
je short loc_68cc66
call near ptr _rand
xor ebx, ebx
and al, 3
cmp al, 2
setl bl
lea ebx, [ebx + ebx*1 + 2]
jmp short loc_68cc6b
loc_68cc66:
mov ebx, 037h
loc_68cc6b:
push 02Ch
call near ptr _ZN5CTasknwEj
mov ebp, eax
add esp, 4
mov dword ptr [esp + 020h], ebp
test ebp, ebp
mov dword ptr [esp + 018h], 6
je short loc_68ccdd
mov eax, dword ptr [esi + 014h]
test dword ptr [eax + 046Ch], edi
je short loc_68cc9a
mov edi, dword ptr [eax + 058Ch]
jmp short loc_68cc9c
loc_68cc9a:
mov edi, eax
loc_68cc9c:
fld dword ptr [esp + 024h]
push 041200000h
call near ptr __ftol2
push eax
mov eax, dword ptr [esi + 0Ch]
push ebx
push edi
push eax
mov ecx, ebp
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
jmp short loc_68ccdf
loc_68ccba:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je short loc_68ccdd
mov ecx, eax
call near ptr _ZN25CTaskComplexPolicePursuitC2Ev
jmp short loc_68ccdf
loc_68ccdd:
xor eax, eax
loc_68ccdf:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@:byte
extern CTask_85A388__constructor:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_62e6c0:near
extern sub_622cc0:near
extern sub_622d50:near
extern unk_85a410:byte
extern unk_85a414:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86DAC4__m24
public loc_62e6ed
public loc_62e6fd
public loc_62e75b
public loc_62e75d
public loc_62e7ac
public loc_62e7ae
public loc_62e816
public loc_62e818
public loc_62e874
public loc_62e899
.text segment byte public use32 'CODE'
CTask_86DAC4__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62e6c0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
lea ebp, [edi + 010h]
je short loc_62e6ed
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_62e6ed:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea esi, [edi + 014h]
je short loc_62e6fd
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_62e6fd:
mov eax, dword ptr [esp + 028h]
push eax
mov ecx, edi
call near ptr sub_622d50
mov ecx, edi
mov dword ptr [esi], eax
call near ptr sub_622cc0
cmp dword ptr [esi], 0
mov dword ptr [ebp], eax
je near ptr loc_62e899
test eax, eax
je near ptr loc_62e899
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esi]
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_62e75b
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_62e75d
loc_62e75b:
xor edi, edi
loc_62e75d:
push 054h
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 1
je short loc_62e7ac
mov ecx, dword ptr ds:[unk_85a414]
mov edx, dword ptr ds:[unk_85a410]
push 1
push 1
push ecx
mov ecx, dword ptr [esi]
push edx
push 03F800000h
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_85A388__constructor
jmp short loc_62e7ae
loc_62e7ac:
xor eax, eax
loc_62e7ae:
mov dword ptr [esp + 0Ch], offset ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@
mov dword ptr [esp + 010h], 03FC00000h
mov dword ptr [esp + 014h], 040490FDBh
push eax
mov ecx, edi
mov dword ptr [esp + 024h], 2
mov dword ptr [eax + 044h], 03FC00000h
mov dword ptr [eax + 048h], 040490FDBh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov byte ptr [esp + 020h], 3
je short loc_62e816
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [ebp]
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_62e818
loc_62e816:
xor eax, eax
loc_62e818:
push eax
mov ecx, edi
mov byte ptr [esp + 024h], 2
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov byte ptr [esp + 020h], 4
je short loc_62e874
push 041000000h
push 0
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
push eax
mov ecx, edi
mov byte ptr [esp + 024h], 2
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, edi
pop edi
pop esi
pop ebp
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_62e874:
xor eax, eax
push eax
mov ecx, edi
mov byte ptr [esp + 024h], 2
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, edi
pop edi
pop esi
pop ebp
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_62e899:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
xor eax, eax
pop ebp
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h
.text ends
end

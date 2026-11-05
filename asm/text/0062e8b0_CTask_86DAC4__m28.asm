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
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_62e8b0:near
extern sub_622cc0:near
extern unk_85a410:byte
extern unk_85a414:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86DAC4__m28
public loc_62e8e8
public loc_62e8f5
public loc_62e90b
public loc_62e962
public loc_62e978
public loc_62e990
public loc_62e99c
public loc_62e9b1
public loc_62e9fc
public loc_62ea03
public loc_62ea35
public loc_62ea37
public loc_62ea86
public loc_62ea88
public loc_62eaf1
public loc_62eaf3
public loc_62eb3b
public loc_62eb4d
public loc_62eb50
.text segment byte public use32 'CODE'
CTask_86DAC4__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62e8b0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea ebp, [esi + 010h]
je short loc_62e8e8
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne near ptr loc_62e978
loc_62e8e8:
mov ecx, dword ptr [ebp]
test ecx, ecx
je short loc_62e8f5
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_62e8f5:
mov ecx, esi
call near ptr sub_622cc0
test eax, eax
mov dword ptr [ebp], eax
je short loc_62e90b
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_62e90b:
cmp dword ptr [ebp], 0
jne short loc_62e978
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push ebx
call dword ptr [eax + 018h]
test al, al
je short loc_62e978
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_62e962
push 041000000h
push 0
push 0
push -1
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop esi
pop ebp
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_62e962:
pop esi
pop ebp
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_62e978:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
push edi
lea edi, [esi + 014h]
je short loc_62e990
call near ptr _ZNK4CPed7IsAliveEv
test al, al
jne near ptr loc_62eb4d
loc_62e990:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_62e99c
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_62e99c:
mov ecx, esi
call near ptr sub_622cc0
test eax, eax
mov dword ptr [edi], eax
je short loc_62e9b1
push edi
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_62e9b1:
cmp dword ptr [edi], 0
mov ecx, dword ptr [esi + 8]
push 0
push 1
push ebx
jne short loc_62ea03
mov edx, dword ptr [ecx]
call dword ptr [edx + 018h]
test al, al
je near ptr loc_62eb4d
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 1
je short loc_62e9fc
push 041000000h
push 0
push 0
push -1
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_62eb50
loc_62e9fc:
xor eax, eax
jmp near ptr loc_62eb50
loc_62ea03:
mov eax, dword ptr [ecx]
call dword ptr [eax + 018h]
test al, al
je near ptr loc_62eb4d
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 2
je short loc_62ea35
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
jmp short loc_62ea37
loc_62ea35:
xor esi, esi
loc_62ea37:
push 054h
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 3
je short loc_62ea86
mov ecx, dword ptr ds:[unk_85a414]
mov edx, dword ptr ds:[unk_85a410]
push 1
push 1
push ecx
mov ecx, dword ptr [edi]
push edx
push 03F800000h
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_85A388__constructor
jmp short loc_62ea88
loc_62ea86:
xor eax, eax
loc_62ea88:
mov dword ptr [esp + 010h], offset ??_7CEntitySeekPosCalculatorRadiusAngleOffset@@6B@
mov dword ptr [esp + 014h], 03FC00000h
mov dword ptr [esp + 018h], 040490FDBh
mov ebx, 4
push eax
mov ecx, esi
mov dword ptr [esp + 028h], ebx
mov dword ptr [eax + 044h], 03FC00000h
mov dword ptr [eax + 048h], 040490FDBh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov byte ptr [esp + 024h], 5
je short loc_62eaf1
mov edx, dword ptr ds:[unk_86fc80]
mov ecx, dword ptr ds:[unk_86fc7c]
push edx
mov edx, dword ptr [ebp]
push ecx
push edx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_62eaf3
loc_62eaf1:
xor eax, eax
loc_62eaf3:
push eax
mov ecx, esi
mov byte ptr [esp + 028h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov byte ptr [esp + 024h], 6
je short loc_62eb3b
push 041000000h
push 0
push 0
push 07D0h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
push eax
mov ecx, esi
mov byte ptr [esp + 028h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
jmp short loc_62eb50
loc_62eb3b:
xor eax, eax
push eax
mov ecx, esi
mov byte ptr [esp + 028h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov eax, esi
jmp short loc_62eb50
loc_62eb4d:
mov eax, dword ptr [esi + 8]
loc_62eb50:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

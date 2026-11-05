.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_638290:near
extern aIdleSunbathing:byte
extern aStartSunbathing:byte
extern aStopSunbathing:byte
extern aSunbathe:byte
extern dummy_62EB80:near
extern random:near
extern sub_632190:near
public sub_638290
public loc_6382d7
public loc_63834d
public loc_638369
public loc_638386
public loc_638392
public loc_6383a4
public loc_6383b4
public loc_6383f8
public loc_63840d
public loc_638417
public loc_638446
public loc_638485
public loc_6384a1
public loc_6384bc
public loc_6384c0
public loc_6384f7
public loc_63850b
public loc_63854b
public loc_63854d
public loc_63854f
.text segment byte public use32 'CODE'
sub_638290:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_638290
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
push edi
xor edi, edi
test ecx, ecx
je short loc_6382d7
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, ebx
jne short loc_6382d7
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_6382d7:
cmp ebx, 01ADh
jg near ptr loc_6384f7
je near ptr loc_638485
sub ebx, 0CAh
je near ptr loc_6383f8
sub ebx, 0D8h
je short loc_63834d
sub ebx, 0Ah
jne near ptr loc_63854f
mov esi, dword ptr [esi + 020h]
push 020h
add esi, 0F4h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 2
je near ptr loc_63854b
push 1
push offset aStartSunbathing
push 01ACh
push 040800000h
push esi
push 030h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
jmp near ptr loc_63854d
loc_63834d:
mov ecx, dword ptr [esi + 028h]
mov dl, byte ptr [ecx + 010h]
test dl, dl
mov eax, dword ptr [esi + 020h]
lea edi, [eax + 0EFh]
je short loc_6383a4
test eax, eax
je short loc_638369
cmp eax, 2
jne short loc_6383a4
loc_638369:
add esi, 014h
mov ecx, esi
call near ptr dummy_62EB80
add eax, 03E8h
cmp eax, 02EE0h
jle short loc_638386
mov eax, 02EE0h
jmp short loc_638392
loc_638386:
mov ecx, esi
call near ptr dummy_62EB80
add eax, 03E8h
loc_638392:
push eax
push 0BB8h
call near ptr random
add esp, 8
mov esi, eax
jmp short loc_6383b4
loc_6383a4:
lea ecx, [esi + 014h]
call near ptr dummy_62EB80
mov esi, eax
add esi, 03E8h
loc_6383b4:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 3
je near ptr loc_63854b
push 1
push offset aSunbathe
push 01A2h
push esi
push 0C0800000h
push 040800000h
push edi
push 02Fh
mov ecx, eax
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
jmp near ptr loc_63854d
loc_6383f8:
mov edx, dword ptr [esi + 028h]
mov al, byte ptr [edx + 010h]
test al, al
jne short loc_63840d
mov ecx, esi
call near ptr sub_632190
test al, al
jne short loc_638417
loc_63840d:
mov eax, dword ptr [esi + 024h]
mov cl, byte ptr [eax + 010h]
test cl, cl
jne short loc_638446
loc_638417:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_63854b
push 02710h
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp near ptr loc_63854d
loc_638446:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 1
je near ptr loc_63854b
push 01388h
push 03E8h
call near ptr random
add esp, 8
push eax
mov ecx, esi
call near ptr ??0CTaskSimplePause@@QAE@H@Z
jmp near ptr loc_63854d
loc_638485:
mov esi, dword ptr [esi + 020h]
test esi, esi
jne short loc_6384a1
push 3
push esi
call near ptr random
mov esi, eax
add esp, 8
add esi, 0FEh
jmp short loc_6384c0
loc_6384a1:
cmp esi, 2
jne short loc_6384bc
push 3
push 0
call near ptr random
mov esi, eax
add esp, 8
add esi, 0101h
jmp short loc_6384c0
loc_6384bc:
mov esi, dword ptr [esp + 01Ch]
loc_6384c0:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 4
je short loc_63854b
push 1
push offset aIdleSunbathing
push 01ADh
push 040800000h
push esi
push 030h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
jmp short loc_63854d
loc_6384f7:
cmp ebx, 01AEh
je short loc_63850b
cmp ebx, 0516h
jne short loc_63854f
xor edi, edi
jmp short loc_63854f
loc_63850b:
mov esi, dword ptr [esi + 020h]
push 020h
add esi, 0F9h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 5
je short loc_63854b
push 0
push offset aStopSunbathing
push 01AEh
push 040800000h
push esi
push 030h
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
jmp short loc_63854d
loc_63854b:
xor eax, eax
loc_63854d:
mov edi, eax
loc_63854f:
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

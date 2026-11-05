.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5ef160:near
public _ZN13CPedAttractor18BroadcastDepartureEP4CPed
public loc_5ef18b
public loc_5ef199
public loc_5ef1a2
public loc_5ef1b7
public loc_5ef1bf
public loc_5ef1c6
public loc_5ef1e0
public loc_5ef22e
public loc_5ef267
public loc_5ef269
public loc_5ef2af
public loc_5ef2b1
public loc_5ef2ee
public loc_5ef2f8
public loc_5ef305
public loc_5ef313
public loc_5ef326
public loc_5ef32a
public loc_5ef340
public loc_5ef34c
public loc_5ef35f
public loc_5ef36b
public loc_5ef377
public loc_5ef388
public loc_5ef390
public loc_5ef3e9
public loc_5ef3eb
public loc_5ef409
public loc_5ef40b
.text segment byte public use32 'CODE'
_ZN13CPedAttractor18BroadcastDepartureEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_5ef160
push eax
mov dword ptr fs:[0], esp
sub esp, 034h
push ebx
push ebp
mov ebp, ecx
mov ecx, dword ptr [ebp + 020h]
test ecx, ecx
push esi
push edi
jne short loc_5ef18b
mov dword ptr [esp + 014h], ecx
jmp short loc_5ef199
loc_5ef18b:
mov eax, dword ptr [ebp + 024h]
sub eax, ecx
sar eax, 2
mov dword ptr [esp + 014h], eax
mov ecx, eax
loc_5ef199:
xor esi, esi
test ecx, ecx
jle short loc_5ef1bf
mov eax, dword ptr [ebp + 020h]
loc_5ef1a2:
mov edx, dword ptr [esp + 054h]
cmp dword ptr [eax + esi*4], edx
je short loc_5ef1b7
inc esi
cmp esi, ecx
jl short loc_5ef1a2
xor al, al
jmp near ptr loc_5ef40b
loc_5ef1b7:
test esi, esi
mov dword ptr [esp + 024h], esi
jge short loc_5ef1c6
loc_5ef1bf:
xor al, al
jmp near ptr loc_5ef40b
loc_5ef1c6:
inc esi
cmp esi, ecx
jge near ptr loc_5ef2ee
mov eax, esi
imul eax, eax, 07D0h
mov dword ptr [esp + 010h], eax
lea ebx, [esi - 1]
mov edi, edi
loc_5ef1e0:
mov eax, dword ptr [ebp + 020h]
mov eax, dword ptr [eax + esi*4]
mov edx, dword ptr [ebp]
mov dword ptr [esp + 020h], eax
lea eax, [esp + 02Ch]
push eax
push ebx
mov ecx, ebp
call dword ptr [edx + 0Ch]
mov edx, dword ptr [ebp]
lea eax, [esp + 01Ch]
push eax
push ebx
mov ecx, ebp
call dword ptr [edx + 010h]
mov ecx, dword ptr [ebp + 048h]
push 040h
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 04Ch], edi
je short loc_5ef22e
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
loc_5ef22e:
push 020h
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 04Ch], 1
je short loc_5ef267
mov edx, dword ptr [esp + 010h]
push 041000000h
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_5ef269
loc_5ef267:
xor eax, eax
loc_5ef269:
push eax
mov ecx, edi
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 04Ch], 2
je short loc_5ef2af
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push 4
push ebx
push ecx
push edx
lea ecx, [esp + 03Ch]
push ecx
push ebp
mov ecx, eax
call near ptr _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
jmp short loc_5ef2b1
loc_5ef2af:
xor eax, eax
loc_5ef2b1:
push eax
mov ecx, edi
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov edx, dword ptr [esp + 020h]
push edi
push edx
mov ecx, ebp
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
inc esi
add ecx, 07D0h
inc ebx
cmp esi, eax
mov dword ptr [esp + 010h], ecx
jl near ptr loc_5ef1e0
mov edx, dword ptr [esp + 054h]
loc_5ef2ee:
mov ecx, dword ptr [ebp + 030h]
mov eax, dword ptr [ebp + 034h]
cmp ecx, eax
je short loc_5ef32a
loc_5ef2f8:
cmp dword ptr [ecx], edx
je short loc_5ef305
add ecx, 014h
cmp ecx, eax
jne short loc_5ef2f8
jmp short loc_5ef32a
loc_5ef305:
mov edx, dword ptr [ebp + 034h]
lea eax, [ecx + 014h]
cmp eax, edx
je short loc_5ef326
mov ebx, ecx
sub ebx, eax
loc_5ef313:
lea edi, [ebx + eax*1]
mov esi, eax
add eax, 014h
cmp eax, edx
mov ecx, 5
rep movsd
jne short loc_5ef313
loc_5ef326:
add dword ptr [ebp + 034h], -014h
loc_5ef32a:
mov eax, dword ptr [ebp + 020h]
mov ecx, dword ptr [esp + 024h]
lea edx, [eax + ecx*4]
mov ecx, dword ptr [ebp + 024h]
lea eax, [edx + 4]
cmp eax, ecx
je short loc_5ef34c
sub edx, eax
loc_5ef340:
mov esi, dword ptr [eax]
mov dword ptr [edx + eax*1], esi
add eax, 4
cmp eax, ecx
jne short loc_5ef340
loc_5ef34c:
add dword ptr [ebp + 024h], -4
mov eax, dword ptr [ebp + 010h]
xor edi, edi
cmp eax, edi
jne short loc_5ef35f
mov dword ptr [esp + 054h], edi
jmp short loc_5ef36b
loc_5ef35f:
mov ecx, dword ptr [ebp + 014h]
sub ecx, eax
sar ecx, 2
mov dword ptr [esp + 054h], ecx
loc_5ef36b:
mov eax, dword ptr [esp + 054h]
test eax, eax
jle near ptr loc_5ef409
loc_5ef377:
mov eax, dword ptr [ebp + 010h]
mov ebx, dword ptr [eax + edi*4]
mov eax, dword ptr [ebp + 020h]
test eax, eax
jne short loc_5ef388
xor esi, esi
jmp short loc_5ef390
loc_5ef388:
mov esi, dword ptr [ebp + 024h]
sub esi, eax
sar esi, 2
loc_5ef390:
mov edx, dword ptr [ebp]
lea eax, [esp + 038h]
push eax
push esi
mov ecx, ebp
call dword ptr [edx + 0Ch]
mov edx, dword ptr [ebp]
lea eax, [esp + 014h]
push eax
push esi
mov ecx, ebp
call dword ptr [edx + 010h]
mov ecx, dword ptr [ebp + 044h]
push 02Ch
mov dword ptr [esp + 028h], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 04Ch], 3
je short loc_5ef3e9
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
push 4
push esi
push edx
push ecx
lea edx, [esp + 048h]
push edx
push ebp
mov ecx, eax
call near ptr _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
jmp short loc_5ef3eb
loc_5ef3e9:
xor eax, eax
loc_5ef3eb:
push eax
push ebx
mov ecx, ebp
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN13CPedAttractor13SetTaskForPedEP4CPedP5CTask
mov eax, dword ptr [esp + 054h]
inc edi
cmp edi, eax
jl near ptr loc_5ef377
loc_5ef409:
mov al, 1
loc_5ef40b:
mov ecx, dword ptr [esp + 044h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 040h
ret 4
.text ends
end

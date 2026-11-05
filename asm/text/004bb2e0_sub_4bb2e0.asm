.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern CTaskComplexDie__ctor:near
extern CTaskComplexFleeEntity__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTask_858EB0__constructor:near
extern _ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4bb2e0:near
extern fZero:byte
extern unk_86f660:byte
extern unk_86f664:byte
extern unk_86f668:byte
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bb2e0
public loc_4bb328
public loc_4bb356
public loc_4bb36d
public loc_4bb3a1
public loc_4bb3c3
public loc_4bb3f1
public loc_4bb414
public loc_4bb444
public loc_4bb446
public loc_4bb4a4
public loc_4bb4ba
public loc_4bb4dd
public loc_4bb51f
public loc_4bb565
public loc_4bb5ab
public loc_4bb5ef
public loc_4bb639
public loc_4bb63b
public def_4BB3BC
public jpt_4BB3BC
public loc_4bb670
.text segment byte public use32 'CODE'
sub_4bb2e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bb2e0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
push esi
mov ebp, ecx
mov ecx, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [ecx + 014h]
xor esi, esi
cmp edi, esi
db 0Fh,084h,032h,03h,00h,00h ; je 0x4bb63e
mov al, byte ptr [edi + 036h]
and al, 0F8h
cmp al, 028h
je short loc_4bb328
fld dword ptr [edi + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4bb3a1
loc_4bb328:
mov eax, dword ptr [ebp]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_4bb3a1
mov eax, dword ptr [eax + 058Ch]
cmp eax, edi
jne short loc_4bb3a1
cmp eax, esi
je short loc_4bb36d
cmp dword ptr [eax + 0590h], 9
je short loc_4bb356
cmp dword ptr [eax + 0594h], 2
jne short loc_4bb36d
loc_4bb356:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
push edx
push eax
push ecx
mov ecx, ebp
call near ptr _ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_
db 0E9h,0D1h,02h,00h,00h ; jmp 0x4bb63e
loc_4bb36d:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], esi
db 0Fh,084h,0B2h,02h,00h,00h ; je 0x4bb639
push esi
push esi
push esi
push esi
push esi
push 040800000h
push 0Fh
push esi
push esi
mov ecx, eax
call near ptr CTaskComplexDie__ctor
db 0E9h,09Ah,02h,00h,00h ; jmp 0x4bb63b
loc_4bb3a1:
movsx eax, word ptr [ecx + 0Eh]
add eax, 0FFFFFD40h
cmp eax, 0CFh
db 0Fh,087h,089h,02h,00h,00h ; ja 0x4bb63e
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x4bb670]
dd offset loc_4bb670
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x4bb654]
dd offset jpt_4BB3BC
loc_4bb3c3:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 1
je near ptr loc_4bb639
push 1
push esi
push esi
mov ecx, eax
call near ptr CTask_858EB0__constructor
jmp near ptr loc_4bb63b
loc_4bb3f1:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 2
je short loc_4bb414
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
loc_4bb414:
or ebx, 0FFFFFFFFh
push 014h
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je short loc_4bb444
push 1
push 0
push 0
mov ecx, eax
call near ptr CTask_858EB0__constructor
jmp short loc_4bb446
loc_4bb444:
xor eax, eax
loc_4bb446:
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je short loc_4bb4a4
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
push edx
push 041700000h
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov dword ptr [ebp + 024h], esi
jmp near ptr def_4BB3BC
loc_4bb4a4:
xor eax, eax
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov dword ptr [ebp + 024h], esi
jmp near ptr def_4BB3BC
loc_4bb4ba:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 5
je short loc_4bb4dd
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov esi, eax
loc_4bb4dd:
or ebx, 0FFFFFFFFh
push 014h
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 6
je short loc_4bb4a4
push 1
push 0
push 0
mov ecx, eax
call near ptr CTask_858EB0__constructor
push eax
mov ecx, esi
mov dword ptr [esp + 01Ch], ebx
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov dword ptr [ebp + 024h], esi
jmp near ptr def_4BB3BC
loc_4bb51f:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 7
je near ptr loc_4bb639
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
push ecx
push 041700000h
push esi
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4bb63b
loc_4bb565:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 8
je near ptr loc_4bb639
mov edx, dword ptr ds:[unk_86f668]
mov ecx, dword ptr ds:[unk_86f664]
push edx
mov edx, dword ptr ds:[unk_86f660]
push ecx
push edx
push 041700000h
push esi
push edi
mov ecx, eax
call near ptr CTaskComplexFleeEntity__ctor
jmp near ptr loc_4bb63b
loc_4bb5ab:
mov eax, dword ptr [ebp]
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, esi
je short loc_4bb5ef
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4bb5ef
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 9
je short loc_4bb639
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp short loc_4bb63b
loc_4bb5ef:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, esi
mov dword ptr [esp + 018h], 0Ah
je short loc_4bb639
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
mov ecx, dword ptr [ebp]
push edx
mov edx, dword ptr [ecx + 058Ch]
push esi
push edx
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4bb63b
loc_4bb639:
xor eax, eax
loc_4bb63b:
mov dword ptr [ebp + 024h], eax
def_4BB3BC:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
nop
jpt_4BB3BC:
dd offset loc_4bb3c3
dd offset loc_4bb3f1
dd offset loc_4bb4ba
dd offset loc_4bb5ab
dd offset loc_4bb565
dd offset loc_4bb51f
dd offset def_4BB3BC
loc_4bb670:
db 00h,06h,01h,02h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,03h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,04h,06h,05h
.text ends
end

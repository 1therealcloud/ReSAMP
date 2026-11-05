.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleLookAbout@@6B@:byte
extern CTask_86DA48__constructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _ZTV15CTaskSimpleNone:byte
extern __ftol2:near
extern _eh_handler_69bca0:near
extern _rand:near
extern aLookabout:byte
extern dummy_699DB0:near
extern dummy_699F00:near
extern sub_5f7540:near
extern sub_5f7660:near
extern sub_5f8510:near
extern sub_699dd0:near
extern sub_69a420:near
extern sub_69a4c0:near
extern sub_69b5b0:near
extern sub_69b860:near
extern unk_858b14:byte
extern unk_859948:byte
extern unk_c1a554:byte
public sub_69bca0
public loc_69bd31
public loc_69bd65
public loc_69bd88
public loc_69bd8b
public loc_69bdbc
public loc_69bdbf
public loc_69be00
public loc_69be4e
public def_69BE47
public loc_69beb6
public loc_69beb8
public loc_69bec9
public loc_69bf12
public loc_69bf2a
public loc_69bf57
public loc_69bf59
public loc_69bfd8
public loc_69bfda
public loc_69bfef
public loc_69c04f
public loc_69c06a
public loc_69c080
public loc_69c0ca
public def_69C0C3
public loc_69c136
public loc_69c138
public loc_69c14a
public loc_69c183
public loc_69c1b5
public loc_69c1b7
public loc_69c1f3
public loc_69c203
public jpt_69BE47
public loc_69c228
public jpt_69C0C3
public loc_69c238
.text segment byte public use32 'CODE'
sub_69bca0:
push -1
push offset _eh_handler_69bca0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 02D0h
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ecx, [esp + 0128h]
mov dword ptr [esp + 010h], esi
call near ptr dummy_699DB0
lea ecx, [esp + 0ACh]
call near ptr dummy_699DB0
lea ecx, [esp + 01A4h]
call near ptr dummy_699F00
mov edi, dword ptr [esp + 02F0h]
mov eax, dword ptr [edi]
add eax, 8
push eax
lea ecx, [esp + 0B0h]
call near ptr sub_699dd0
mov eax, dword ptr [edi]
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_69bd31
mov eax, dword ptr [edi]
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_69bd31
lea ecx, [esp + 0ACh]
call near ptr sub_69a420
loc_69bd31:
mov al, byte ptr ds:[unk_c1a554]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne short loc_69bd65
mov eax, dword ptr [esi + 4]
cmp eax, ebx
db 0Fh,084h,023h,03h,00h,00h ; je 0x69c06a
movsx ecx, byte ptr [eax + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + eax*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
db 0Fh,085h,05h,03h,00h,00h ; jne 0x69c06a
loc_69bd65:
lea edx, [esp + 0ACh]
push edx
lea ecx, [esp + 012Ch]
call near ptr sub_69a4c0
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_69bd88
lea eax, [ecx + 030h]
jmp short loc_69bd8b
loc_69bd88:
add eax, 4
loc_69bd8b:
mov edx, dword ptr [eax]
push 041F00000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr sub_69b860
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
add esp, 010h
cmp ecx, ebx
je short loc_69bdbc
lea eax, [ecx + 030h]
jmp short loc_69bdbf
loc_69bdbc:
add eax, 4
loc_69bdbf:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 0134h]
push ecx
call near ptr sub_69b5b0
mov eax, dword ptr [esp + 0138h]
xor ebp, ebp
add esp, 010h
cmp eax, ebx
mov dword ptr [esp + 01Ch], ebp
db 0Fh,08Eh,071h,02h,00h,00h ; jle 0x69c06a
add edi, 0Ch
mov dword ptr [esp + 028h], edi
loc_69be00:
mov edx, dword ptr [esp + 028h]
mov edi, dword ptr [esp + ebp*4 + 012Ch]
mov ecx, dword ptr [esp + 02F0h]
push edx
push edi
call near ptr sub_5f7660
cmp eax, ebx
db 074h,047h ; je 0x69be64
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0405h
db 07Fh,023h ; jg 0x69be4e
cmp eax, 0404h
db 0Fh,08Dh,019h,02h,00h,00h ; jge 0x69c04f
sub eax, 03FCh
cmp eax, 6
db 077h,024h ; ja 0x69be64
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x69c228]
dd offset loc_69c228
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x69c220]
dd offset jpt_69BE47
loc_69be4e:
cmp eax, 044Dh
je near ptr loc_69c04f
cmp eax, 05DEh
je near ptr loc_69c04f
def_69BE47:
lea ecx, [esp + 02Ch]
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov dword ptr [esp + 02E8h], ebx
je short loc_69bec9
cmp dword ptr [edi + 058Ch], ebx
je short loc_69bec9
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 1
je short loc_69beb6
mov ecx, dword ptr [edi + 058Ch]
push ebx
push 1
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_69beb8
loc_69beb6:
xor eax, eax
loc_69beb8:
push eax
lea ecx, [esp + 030h]
mov byte ptr [esp + 02ECh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_69bec9:
mov eax, dword ptr [esi + 8]
or ebp, 0FFFFFFFFh
cmp eax, ebp
je short loc_69bf2a
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 2
je short loc_69bf12
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86DA48__constructor
push eax
lea ecx, [esp + 030h]
mov byte ptr [esp + 02ECh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_69bfef
loc_69bf12:
xor eax, eax
push eax
lea ecx, [esp + 030h]
mov byte ptr [esp + 02ECh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
jmp near ptr loc_69bfef
loc_69bf2a:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 3
je short loc_69bf57
mov edx, dword ptr [esi + 4]
push 2
push ebx
push ebx
push ebx
push ebp
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69bf59
loc_69bf57:
xor eax, eax
loc_69bf59:
push eax
lea ecx, [esp + 030h]
mov byte ptr [esp + 02ECh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 034h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, ebx
mov byte ptr [esp + 02E8h], 4
je short loc_69bfd8
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
push ebx
push offset aLookabout
fmul dword ptr ds:[unk_858b14]
push 01A6h
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov ecx, 03E8h
sub ecx, eax
push ecx
push 0C0800000h
push 040800000h
push 9
push ebx
mov ecx, esi
call near ptr _ZN23CTaskSimpleRunTimedAnimC2E12AssocGroupId11AnimationIdffiiPKcb
mov dword ptr [esi], offset ??_7CTaskSimpleLookAbout@@6B@
jmp short loc_69bfda
loc_69bfd8:
xor esi, esi
loc_69bfda:
push esi
lea ecx, [esp + 030h]
mov byte ptr [esp + 02ECh], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov esi, dword ptr [esp + 010h]
loc_69bfef:
lea ecx, [esp + 020h]
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 020h], offset _ZTV15CTaskSimpleNone
mov ecx, dword ptr [esp + 02F0h]
push ebp
lea edx, [esp + 024h]
push edx
push ebx
lea eax, [esp + 038h]
push eax
push 1
push edi
mov byte ptr [esp + 0300h], 5
call near ptr sub_5f8510
lea ecx, [esp + 020h]
mov byte ptr [esp + 02E8h], bl
mov dword ptr [esp + 020h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 02E8h], ebp
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov ebp, dword ptr [esp + 01Ch]
loc_69c04f:
mov eax, dword ptr [esp + 0128h]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 01Ch], ebp
db 0Fh,08Ch,09Dh,0FDh,0FFh,0FFh ; jl 0x69be00
mov edi, dword ptr [esp + 02F0h]
loc_69c06a:
mov eax, dword ptr [esp + 0ACh]
xor ebp, ebp
cmp eax, ebx
db 0Fh,08Eh,088h,01h,00h,00h ; jle 0x69c203
add edi, 0Ch
mov edi, edi
loc_69c080:
mov esi, dword ptr [esp + ebp*4 + 0B0h]
mov ecx, dword ptr [esp + 02F0h]
push edi
push esi
call near ptr sub_5f7660
cmp eax, ebx
db 074h,047h ; je 0x69c0e0
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0405h
db 07Fh,023h ; jg 0x69c0ca
cmp eax, 0404h
db 0Fh,08Dh,041h,01h,00h,00h ; jge 0x69c1f3
sub eax, 03FCh
cmp eax, 6
db 077h,024h ; ja 0x69c0e0
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x69c238]
dd offset loc_69c238
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x69c230]
dd offset jpt_69C0C3
loc_69c0ca:
cmp eax, 044Dh
je near ptr loc_69c1f3
cmp eax, 05DEh
je near ptr loc_69c1f3
def_69C0C3:
lea ecx, [esp + 06Ch]
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov eax, dword ptr [esi + 046Ch]
test ah, 1
mov dword ptr [esp + 02E8h], 6
je short loc_69c14a
cmp dword ptr [esi + 058Ch], ebx
je short loc_69c14a
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 7
je short loc_69c136
mov ecx, dword ptr [esi + 058Ch]
push ebx
push 1
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_69c138
loc_69c136:
xor eax, eax
loc_69c138:
push eax
lea ecx, [esp + 070h]
mov byte ptr [esp + 02ECh], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_69c14a:
mov edx, dword ptr [esp + 010h]
cmp dword ptr [edx + 8], -1
je short loc_69c183
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 8
je short loc_69c1b5
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86DA48__constructor
jmp short loc_69c1b7
loc_69c183:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov byte ptr [esp + 02E8h], 9
je short loc_69c1b5
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edx + 4]
push 1
push ebx
push ebx
push ebx
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69c1b7
loc_69c1b5:
xor eax, eax
loc_69c1b7:
lea ecx, [esp + 06Ch]
push eax
mov byte ptr [esp + 02ECh], 6
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov ecx, dword ptr [esp + 02F0h]
push ebx
push -1
push edi
lea edx, [esp + 078h]
push edx
push esi
call near ptr sub_5f7540
lea ecx, [esp + 06Ch]
mov dword ptr [esp + 02E8h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
loc_69c1f3:
mov eax, dword ptr [esp + 0ACh]
inc ebp
cmp ebp, eax
db 0Fh,08Ch,07Dh,0FEh,0FFh,0FFh ; jl 0x69c080
loc_69c203:
mov ecx, dword ptr [esp + 02E0h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 02DCh
ret 4
mov edi, edi
jpt_69BE47:
dd offset loc_69c04f
dd offset def_69BE47
loc_69c228:
db 00h,01h,00h,00h,00h,01h,00h,090h
jpt_69C0C3:
dd offset loc_69c1f3
dd offset def_69C0C3
loc_69c238:
db 00h,01h,00h,00h,00h,01h,00h,090h
.text ends
end

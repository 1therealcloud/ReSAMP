.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBkgd:byte
extern aChrm:byte
extern aGama:byte
extern aHist:byte
extern aIccp:byte
extern aIdat:byte
extern aIend:byte
extern aIhdr:byte
extern aOffs:byte
extern aPcal:byte
extern aPhys:byte
extern aPlte:byte
extern aSbit:byte
extern aScal:byte
extern aSplt:byte
extern aSrgb:byte
extern aText_0:byte
extern aTime:byte
extern aTooManyIdatSFo:byte
extern aTrns:byte
extern aZtxt:byte
extern sub_7d2e10:near
extern sub_7d3480:near
extern sub_7d34f0:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1a70:near
extern sub_7e1aa0:near
extern sub_7e1f70:near
extern sub_7e21f0:near
extern sub_7e2600:near
extern sub_7e2770:near
extern sub_7e2b20:near
extern sub_7e2ee0:near
extern sub_7e38a0:near
extern sub_7e3cf0:near
extern sub_7e41a0:near
extern sub_7e4500:near
extern sub_7e48e0:near
extern sub_7e4c40:near
extern sub_7e4f60:near
extern sub_7e5240:near
extern sub_7e5520:near
extern sub_7e5a10:near
extern sub_7e5e90:near
extern sub_7e61d0:near
extern sub_7e6370:near
extern sub_7e6560:near
public sub_7d43e0
public loc_7d43fd
public loc_7d4440
public loc_7d4458
public loc_7d447b
public loc_7d448b
public loc_7d4493
public loc_7d44ba
public loc_7d44cf
public loc_7d44dd
public loc_7d44ec
public loc_7d4506
public loc_7d451b
public loc_7d4530
public loc_7d4545
public loc_7d455a
public loc_7d456f
public loc_7d4584
public loc_7d4599
public loc_7d45ae
public loc_7d45c3
public loc_7d45d5
public loc_7d45e7
public loc_7d45f9
public loc_7d460b
public loc_7d461d
public loc_7d462f
public loc_7d4641
public loc_7d4646
public loc_7d4649
.text segment byte public use32 'CODE'
sub_7d43e0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
push 0
push esi
call near ptr sub_7e1aa0
mov ebp, dword ptr [esp + 020h]
add esp, 8
lea ebx, [esi + 011Ch]
loc_7d43fd:
lea eax, [esp + 014h]
push 4
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 020h]
push ecx
call near ptr sub_7e19f0
push esi
mov edi, eax
call near ptr sub_7d2e10
push 4
push ebx
push esi
call near ptr sub_7e1a70
mov eax, dword ptr [ebx]
mov edx, offset aIhdr
add esp, 020h
cmp eax, dword ptr [edx]
jne short loc_7d4440
push edi
push ebp
push esi
call near ptr sub_7e1f70
jmp near ptr loc_7d4646
loc_7d4440:
mov edx, dword ptr [ebx]
mov ecx, offset aIend
cmp edx, dword ptr [ecx]
jne short loc_7d4458
push edi
push ebp
push esi
call near ptr sub_7e2600
jmp near ptr loc_7d4646
loc_7d4458:
push ebx
push esi
call near ptr sub_7d3480
add esp, 8
test eax, eax
je short loc_7d44ba
mov ecx, dword ptr [ebx]
mov eax, offset aIdat
cmp ecx, dword ptr [eax]
jne short loc_7d448b
test edi, edi
ja short loc_7d447b
test byte ptr [esi + 068h], 8
je short loc_7d4493
loc_7d447b:
push offset aTooManyIdatSFo
push esi
call near ptr sub_7d34f0
add esp, 8
jmp short loc_7d4493
loc_7d448b:
mov eax, dword ptr [esi + 068h]
or al, 8
mov dword ptr [esi + 068h], eax
loc_7d4493:
push edi
push ebp
push esi
call near ptr sub_7e6560
mov eax, dword ptr [ebx]
mov edx, offset aPlte
add esp, 0Ch
cmp eax, dword ptr [edx]
jne near ptr loc_7d4649
mov eax, dword ptr [esi + 068h]
or al, 2
mov dword ptr [esi + 068h], eax
jmp near ptr loc_7d4649
loc_7d44ba:
mov edx, dword ptr [ebx]
mov ecx, offset aIdat
cmp edx, dword ptr [ecx]
jne short loc_7d44ec
test edi, edi
ja short loc_7d44cf
test byte ptr [esi + 068h], 8
je short loc_7d44dd
loc_7d44cf:
push offset aTooManyIdatSFo
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d44dd:
push edi
push esi
call near ptr sub_7e1aa0
add esp, 8
jmp near ptr loc_7d4649
loc_7d44ec:
mov ecx, dword ptr [ebx]
mov eax, offset aPlte
push edi
push ebp
mov edx, dword ptr [eax]
push esi
cmp ecx, edx
jne short loc_7d4506
call near ptr sub_7e21f0
jmp near ptr loc_7d4646
loc_7d4506:
mov eax, dword ptr [ebx]
mov edx, offset aBkgd
cmp eax, dword ptr [edx]
jne short loc_7d451b
call near ptr sub_7e48e0
jmp near ptr loc_7d4646
loc_7d451b:
mov edx, dword ptr [ebx]
mov ecx, offset aChrm
cmp edx, dword ptr [ecx]
jne short loc_7d4530
call near ptr sub_7e2ee0
jmp near ptr loc_7d4646
loc_7d4530:
mov ecx, dword ptr [ebx]
mov eax, offset aGama
cmp ecx, dword ptr [eax]
jne short loc_7d4545
call near ptr sub_7e2770
jmp near ptr loc_7d4646
loc_7d4545:
mov eax, dword ptr [ebx]
mov edx, offset aHist
cmp eax, dword ptr [edx]
jne short loc_7d455a
call near ptr sub_7e4c40
jmp near ptr loc_7d4646
loc_7d455a:
mov edx, dword ptr [ebx]
mov ecx, offset aOffs
cmp edx, dword ptr [ecx]
jne short loc_7d456f
call near ptr sub_7e5240
jmp near ptr loc_7d4646
loc_7d456f:
mov ecx, dword ptr [ebx]
mov eax, offset aPcal
cmp ecx, dword ptr [eax]
jne short loc_7d4584
call near ptr sub_7e5520
jmp near ptr loc_7d4646
loc_7d4584:
mov eax, dword ptr [ebx]
mov edx, offset aScal
cmp eax, dword ptr [edx]
jne short loc_7d4599
call near ptr sub_7e5a10
jmp near ptr loc_7d4646
loc_7d4599:
mov edx, dword ptr [ebx]
mov ecx, offset aPhys
cmp edx, dword ptr [ecx]
jne short loc_7d45ae
call near ptr sub_7e4f60
jmp near ptr loc_7d4646
loc_7d45ae:
mov ecx, dword ptr [ebx]
mov eax, offset aSbit
cmp ecx, dword ptr [eax]
jne short loc_7d45c3
call near ptr sub_7e2b20
jmp near ptr loc_7d4646
loc_7d45c3:
mov eax, dword ptr [ebx]
mov edx, offset aSrgb
cmp eax, dword ptr [edx]
jne short loc_7d45d5
call near ptr sub_7e38a0
jmp short loc_7d4646
loc_7d45d5:
mov edx, dword ptr [ebx]
mov ecx, offset aIccp
cmp edx, dword ptr [ecx]
jne short loc_7d45e7
call near ptr sub_7e3cf0
jmp short loc_7d4646
loc_7d45e7:
mov ecx, dword ptr [ebx]
mov eax, offset aSplt
cmp ecx, dword ptr [eax]
jne short loc_7d45f9
call near ptr sub_7e41a0
jmp short loc_7d4646
loc_7d45f9:
mov eax, dword ptr [ebx]
mov edx, offset aText_0
cmp eax, dword ptr [edx]
jne short loc_7d460b
call near ptr sub_7e61d0
jmp short loc_7d4646
loc_7d460b:
mov edx, dword ptr [ebx]
mov ecx, offset aTime
cmp edx, dword ptr [ecx]
jne short loc_7d461d
call near ptr sub_7e5e90
jmp short loc_7d4646
loc_7d461d:
mov ecx, dword ptr [ebx]
mov eax, offset aTrns
cmp ecx, dword ptr [eax]
jne short loc_7d462f
call near ptr sub_7e4500
jmp short loc_7d4646
loc_7d462f:
mov eax, dword ptr [ebx]
mov edx, offset aZtxt
cmp eax, dword ptr [edx]
jne short loc_7d4641
call near ptr sub_7e6370
jmp short loc_7d4646
loc_7d4641:
call near ptr sub_7e6560
loc_7d4646:
add esp, 0Ch
loc_7d4649:
test byte ptr [esi + 068h], 010h
je near ptr loc_7d43fd
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

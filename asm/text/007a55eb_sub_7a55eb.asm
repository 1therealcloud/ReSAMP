.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotMapExpre:byte
extern aRelativeAddr_2:byte
extern sub_7899a1:near
extern sub_7a396b:near
extern sub_7a3a3f:near
extern sub_7a3b7b:near
extern sub_7a3c97:near
extern sub_7b416c:near
extern sub_7b4298:near
extern sub_7b4383:near
extern sub_7b4533:near
extern sub_7b4a64:near
extern sub_7b4c54:near
extern sub_7b4c5c:near
extern sub_7b4c6c:near
extern sub_7b4d16:near
public sub_7a55eb
public loc_7a5604
public loc_7a5634
public loc_7a56dd
public loc_7a56f3
public loc_7a5723
public loc_7a572d
public loc_7a5732
public loc_7a573e
public loc_7a5748
public loc_7a574a
public loc_7a5756
public loc_7a5762
public loc_7a576e
public loc_7a577a
public loc_7a5786
public loc_7a5792
public loc_7a579b
public loc_7a57a7
public loc_7a57e1
public loc_7a57fc
public loc_7a5808
public loc_7a5814
public loc_7a581b
public loc_7a5858
public loc_7a585c
public loc_7a5860
public loc_7a5864
public loc_7a5868
public loc_7a586c
public loc_7a5870
public loc_7a5893
public loc_7a589c
public loc_7a58a5
public loc_7a58a9
public loc_7a58ab
public loc_7a58b2
public loc_7a58b5
public loc_7a58c3
public loc_7a58d3
public loc_7a58d5
public loc_7a58dc
public loc_7a58ff
.text segment byte public use32 'CODE'
sub_7a55eb:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
push esi
push edi
mov esi, ecx
mov dword ptr [ebp - 0Ch], eax
jbe near ptr loc_7a58d3
loc_7a5604:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [esi + 094h], eax
mov eax, dword ptr [ecx + eax*4]
test eax, eax
mov dword ptr [esi + 098h], eax
je near ptr loc_7a58c3
mov eax, dword ptr [eax + 034h]
test eax, eax
je short loc_7a5634
cmp dword ptr [eax + 4], 0Ch
jne short loc_7a5634
add eax, 030h
mov dword ptr [esi + 09Ch], eax
loc_7a5634:
mov edx, dword ptr [esi + 098h]
mov eax, dword ptr [edx]
test eax, eax
je near ptr loc_7a58c3
mov ebx, dword ptr [edx + 8]
mov ecx, dword ptr [esi + 014h]
mov edi, dword ptr [ebx]
mov edi, dword ptr [ecx + edi*4]
cmp dword ptr [edi + 4], -1
jne near ptr loc_7a58dc
and eax, 0FF000000h
cmp eax, 0E2000000h
ja near ptr loc_7a581b
je near ptr loc_7a5814
cmp eax, 034000000h
ja near ptr loc_7a57a7
je near ptr loc_7a579b
test eax, eax
je near ptr loc_7a5792
cmp eax, 010000000h
je near ptr loc_7a5786
cmp eax, 011000000h
je near ptr loc_7a577a
cmp eax, 024000000h
je near ptr loc_7a576e
cmp eax, 025000000h
je near ptr loc_7a5762
cmp eax, 030000000h
jne near ptr loc_7a58ff
mov eax, dword ptr [edx]
mov dword ptr [ebp - 8], eax
and byte ptr [ebp - 5], 0
cmp dword ptr [ebp - 8], 4
jne short loc_7a56dd
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0101h
je short loc_7a574a
loc_7a56dd:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0102h
je short loc_7a56f3
cmp eax, 0103h
jne short loc_7a5756
loc_7a56f3:
cmp dword ptr [ebp - 8], 4
jne short loc_7a5756
mov eax, dword ptr [edx + 010h]
mov eax, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [esi + 05Ch]
jne short loc_7a5732
mov eax, dword ptr [eax + 050h]
mov ecx, dword ptr [esi + 060h]
and eax, 0FFh
cmp dword ptr [edi], ecx
jne short loc_7a5723
cmp dword ptr [edi + 8], 0
je short loc_7a572d
loc_7a5723:
cmp dword ptr [edx], ecx
jne short loc_7a5756
cmp dword ptr [edx + 8], 0
jne short loc_7a5756
loc_7a572d:
cmp eax, 1
jmp short loc_7a5748
loc_7a5732:
cmp dword ptr [edi], ecx
jne short loc_7a573e
mov edi, dword ptr [edi + 8]
cmp edi, dword ptr [eax + 8]
je short loc_7a574a
loc_7a573e:
cmp dword ptr [edx], ecx
jne short loc_7a5756
mov ecx, dword ptr [edx + 8]
cmp ecx, dword ptr [eax + 8]
loc_7a5748:
jne short loc_7a5756
loc_7a574a:
mov ecx, esi
call near ptr sub_7a396b
jmp near ptr loc_7a58b5
loc_7a5756:
mov ecx, esi
call near ptr sub_7b4c6c
jmp near ptr loc_7a58b2
loc_7a5762:
mov ecx, esi
call near ptr sub_7b4c5c
jmp near ptr loc_7a58b2
loc_7a576e:
mov ecx, esi
call near ptr sub_7b4c54
jmp near ptr loc_7a58b2
loc_7a577a:
mov ecx, esi
call near ptr sub_7b4298
jmp near ptr loc_7a58b2
loc_7a5786:
mov ecx, esi
call near ptr sub_7b4a64
jmp near ptr loc_7a58b2
loc_7a5792:
and dword ptr [ebp - 4], 0
jmp near ptr loc_7a58c3
loc_7a579b:
mov ecx, esi
call near ptr sub_7b416c
jmp near ptr loc_7a58b2
loc_7a57a7:
cmp eax, 040000000h
je short loc_7a5808
cmp eax, 044000000h
je short loc_7a5808
cmp eax, 048000000h
je short loc_7a5808
cmp eax, 04C000000h
je short loc_7a5808
cmp eax, 050000000h
je short loc_7a57e1
cmp eax, 0E1000000h
jne near ptr loc_7a58ff
mov ecx, esi
call near ptr sub_7a3c97
jmp near ptr loc_7a58b2
loc_7a57e1:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jne short loc_7a57fc
mov ecx, esi
call near ptr sub_7b4d16
jmp near ptr loc_7a58b2
loc_7a57fc:
mov dword ptr [ebp - 4], 080004001h
jmp near ptr loc_7a58b5
loc_7a5808:
mov ecx, esi
call near ptr sub_7a3b7b
jmp near ptr loc_7a58b2
loc_7a5814:
push 047h
jmp near ptr loc_7a58ab
loc_7a581b:
mov ecx, 0E9000000h
cmp eax, ecx
ja short loc_7a5870
je short loc_7a586c
cmp eax, 0E3000000h
je short loc_7a5868
cmp eax, 0E4000000h
je short loc_7a5864
cmp eax, 0E5000000h
je short loc_7a5860
cmp eax, 0E6000000h
je short loc_7a585c
cmp eax, 0E7000000h
je short loc_7a5858
cmp eax, 0E8000000h
jne near ptr loc_7a58ff
push 046h
jmp short loc_7a58ab
loc_7a5858:
push 045h
jmp short loc_7a58ab
loc_7a585c:
push 052h
jmp short loc_7a58ab
loc_7a5860:
push 04Ah
jmp short loc_7a58ab
loc_7a5864:
push 049h
jmp short loc_7a58ab
loc_7a5868:
push 048h
jmp short loc_7a58ab
loc_7a586c:
push 04Dh
jmp short loc_7a58ab
loc_7a5870:
cmp eax, 0EA000000h
je short loc_7a58a9
cmp eax, 0EB000000h
je short loc_7a58a5
cmp eax, 0F1000000h
je short loc_7a589c
cmp eax, 0F5000000h
je short loc_7a5893
cmp eax, 0F6000000h
jne short loc_7a58ff
loc_7a5893:
mov ecx, esi
call near ptr sub_7b4533
jmp short loc_7a58b2
loc_7a589c:
mov ecx, esi
call near ptr sub_7b4383
jmp short loc_7a58b2
loc_7a58a5:
push 053h
jmp short loc_7a58ab
loc_7a58a9:
push 04Ch
loc_7a58ab:
mov ecx, esi
call near ptr sub_7a3a3f
loc_7a58b2:
mov dword ptr [ebp - 4], eax
loc_7a58b5:
mov eax, dword ptr [ebp - 4]
cmp eax, 080004001h
je short loc_7a58ff
test eax, eax
jl short loc_7a58d5
loc_7a58c3:
mov eax, dword ptr [ebp - 0Ch]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], eax
jb near ptr loc_7a5604
loc_7a58d3:
xor eax, eax
loc_7a58d5:
pop edi
pop esi
pop ebx
leave
ret 8
loc_7a58dc:
mov eax, dword ptr [esi + 098h]
push offset aRelativeAddr_2
push 0119Fh
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a58d5
loc_7a58ff:
mov eax, dword ptr [esi + 098h]
push offset aCannotMapExpre
push 011B4h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004001h
jmp short loc_7a58d5
.text ends
end

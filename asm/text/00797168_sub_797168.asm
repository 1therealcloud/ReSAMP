.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aConditionalMus:byte
extern aDimensionOfCon:byte
extern aTypeMismatchBe:byte
extern aTypes:byte
extern aValue:byte
extern sub_781f55:near
extern sub_78283c:near
extern sub_783021:near
extern sub_7921dc:near
extern sub_79279c:near
extern sub_79280e:near
extern sub_792897:near
extern sub_7931f4:near
extern sub_793eb2:near
extern sub_794287:near
extern sub_796f1a:near
public sub_797168
public loc_797184
public loc_797191
public loc_79719e
public loc_7971a5
public loc_7971b0
public loc_7971bf
public loc_7971c2
public loc_7971ce
public loc_7971d1
public loc_7971dd
public loc_7971e0
public loc_797211
public loc_797214
public loc_79722e
public loc_79723f
public loc_797248
public loc_797250
public loc_797274
public loc_7972a8
public loc_7972d8
public loc_7972db
public loc_7972de
public loc_7972e7
public loc_797303
public loc_797325
public loc_797345
public loc_797347
public loc_797371
public loc_797373
public loc_79739c
public loc_7973b9
public loc_7973bb
public loc_7973f3
public loc_7973fb
public loc_79740d
public loc_797429
public loc_79742b
public loc_79745d
public loc_797475
public loc_797477
public loc_7974b8
public loc_7974d0
public loc_7974e4
public loc_7974f1
public loc_79750a
public loc_797525
public loc_797529
public loc_79752f
.text segment byte public use32 'CODE'
sub_797168:
push ebp
mov ebp, esp
sub esp, 024h
mov edx, dword ptr [ebp + 8]
push ebx
push edi
xor edi, edi
cmp edx, edi
mov ebx, ecx
mov dword ptr [ebp - 4], ebx
je short loc_797184
cmp dword ptr [edx + 4], 0Ch
jne short loc_79719e
loc_797184:
mov eax, dword ptr [ebp + 0Ch]
cmp eax, edi
je short loc_797191
cmp dword ptr [eax + 4], 0Ch
jne short loc_79719e
loc_797191:
mov ecx, dword ptr [ebp + 010h]
cmp ecx, edi
je short loc_7971a5
cmp dword ptr [ecx + 4], 0Ch
je short loc_7971a5
loc_79719e:
xor eax, eax
jmp near ptr loc_797529
loc_7971a5:
cmp edx, edi
push esi
lea esi, [edx + 030h]
jne short loc_7971b0
lea esi, [ebx + 020h]
loc_7971b0:
cmp edx, edi
mov dword ptr [ebp - 018h], esi
je short loc_7971bf
mov edx, dword ptr [edx + 010h]
mov dword ptr [ebp - 024h], edx
jmp short loc_7971c2
loc_7971bf:
mov dword ptr [ebp - 024h], edi
loc_7971c2:
cmp eax, edi
je short loc_7971ce
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp - 010h], eax
jmp short loc_7971d1
loc_7971ce:
mov dword ptr [ebp - 010h], edi
loc_7971d1:
cmp ecx, edi
je short loc_7971dd
mov eax, dword ptr [ecx + 010h]
mov dword ptr [ebp - 014h], eax
jmp short loc_7971e0
loc_7971dd:
mov dword ptr [ebp - 014h], edi
loc_7971e0:
mov eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 014h]
push 050h
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 8], edi
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_797211
push dword ptr [ebp - 018h]
mov ecx, eax
push 1
push edi
push edi
push 018h
push edi
call near ptr sub_783021
mov dword ptr [ebp - 0Ch], eax
jmp short loc_797214
loc_797211:
mov dword ptr [ebp - 0Ch], edi
loc_797214:
mov esi, dword ptr [ebp - 0Ch]
cmp esi, edi
je short loc_797248
push dword ptr [ebp - 024h]
mov ecx, ebx
call near ptr sub_79279c
test eax, eax
jne short loc_797250
push offset aConditionalMus
loc_79722e:
push 0BCCh
push dword ptr [ebp - 018h]
push ebx
call near ptr sub_7921dc
add esp, 010h
loc_79723f:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_797248:
mov dword ptr [ebp - 0Ch], edi
jmp near ptr loc_7974e4
loc_797250:
add esi, 010h
push esi
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 014h]
mov ecx, ebx
push dword ptr [ebp - 010h]
call near ptr sub_794287
test eax, eax
jge short loc_797274
push offset aTypeMismatchBe
jmp short loc_79722e
loc_797274:
mov eax, dword ptr [esi]
cmp eax, edi
je short loc_7972e7
cmp dword ptr [eax + 4], 8
push 024h
jne short loc_7972a8
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7972db
mov esi, dword ptr [esi]
push 0200h
push dword ptr [esi + 01Ch]
mov ecx, eax
push dword ptr [esi + 018h]
push edi
push 2
call near ptr sub_78283c
mov dword ptr [ebp - 8], eax
jmp short loc_7972de
loc_7972a8:
call near ptr _Znwj
mov ebx, eax
cmp ebx, edi
pop ecx
je short loc_7972d8
mov ecx, dword ptr [ebp - 4]
push 0200h
push dword ptr [esi]
call near ptr sub_79280e
push eax
push 1
push edi
push 2
mov ecx, ebx
call near ptr sub_78283c
mov ebx, dword ptr [ebp - 4]
mov dword ptr [ebp - 8], eax
jmp short loc_7972de
loc_7972d8:
mov ebx, dword ptr [ebp - 4]
loc_7972db:
mov dword ptr [ebp - 8], edi
loc_7972de:
cmp dword ptr [ebp - 8], edi
je near ptr loc_79723f
loc_7972e7:
push edi
push dword ptr [ebp - 024h]
mov ecx, ebx
push dword ptr [ebp - 8]
call near ptr sub_793eb2
test eax, eax
jne short loc_797303
push offset aDimensionOfCon
jmp near ptr loc_79722e
loc_797303:
cmp dword ptr [ebp + 8], edi
je short loc_797325
push edi
push edi
push dword ptr [ebp + 8]
mov ecx, ebx
push dword ptr [ebp - 8]
call near ptr sub_796f1a
cmp eax, edi
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [ecx + 020h], eax
je near ptr loc_79723f
loc_797325:
push 050h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_797345
push dword ptr [ebp - 018h]
mov ecx, eax
push 1
push edi
push edi
push edi
push edi
call near ptr sub_783021
mov esi, eax
jmp short loc_797347
loc_797345:
xor esi, esi
loc_797347:
cmp esi, edi
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [eax + 024h], esi
je near ptr loc_79723f
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_797371
push offset aTypes
push edi
push edi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_797373
loc_797371:
xor eax, eax
loc_797373:
cmp eax, edi
mov dword ptr [esi + 010h], eax
je near ptr loc_79723f
mov ecx, dword ptr [ebp - 01Ch]
cmp ecx, edi
je short loc_79739c
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 010h]
cmp dword ptr [eax + 8], edi
je near ptr loc_79723f
loc_79739c:
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
mov ebx, offset aValue
je short loc_7973b9
push ebx
push edi
push edi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_7973bb
loc_7973b9:
xor eax, eax
loc_7973bb:
cmp eax, edi
mov dword ptr [esi + 020h], eax
je near ptr loc_79723f
cmp dword ptr [ebp + 0Ch], edi
je short loc_79740d
mov edx, dword ptr [ebp - 01Ch]
cmp dword ptr [ebp - 010h], edx
je short loc_7973f3
mov ecx, dword ptr [ebp - 4]
push edx
push dword ptr [ebp - 010h]
call near ptr sub_792897
test eax, eax
jne short loc_7973f3
mov ecx, dword ptr [ebp - 4]
push edi
push edi
push dword ptr [ebp + 0Ch]
push edx
call near ptr sub_796f1a
jmp short loc_7973fb
loc_7973f3:
push dword ptr [ebp + 0Ch]
call near ptr sub_781f55
loc_7973fb:
mov ecx, dword ptr [esi + 020h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 020h]
cmp dword ptr [eax + 8], edi
je near ptr loc_79723f
loc_79740d:
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_797429
push offset aTypes
push edi
push edi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79742b
loc_797429:
xor eax, eax
loc_79742b:
cmp eax, edi
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ecx + 0Ch], eax
je near ptr loc_79723f
mov ecx, dword ptr [ebp - 020h]
cmp ecx, edi
je short loc_79745d
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 0Ch]
cmp dword ptr [eax + 8], edi
je near ptr loc_79723f
loc_79745d:
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_797475
push ebx
push edi
push edi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_797477
loc_797475:
xor eax, eax
loc_797477:
cmp eax, edi
mov ecx, dword ptr [esi + 020h]
mov dword ptr [ecx + 0Ch], eax
je near ptr loc_79723f
cmp dword ptr [ebp + 010h], edi
je short loc_7974d0
mov edx, dword ptr [ebp - 020h]
cmp dword ptr [ebp - 014h], edx
je near ptr loc_79752f
mov ecx, dword ptr [ebp - 4]
push edx
push dword ptr [ebp - 014h]
call near ptr sub_792897
test eax, eax
jne near ptr loc_79752f
mov ecx, dword ptr [ebp - 4]
push edi
push edi
push dword ptr [ebp + 010h]
push edx
call near ptr sub_796f1a
loc_7974b8:
mov ecx, dword ptr [esi + 020h]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 020h]
mov eax, dword ptr [eax + 0Ch]
cmp dword ptr [eax + 8], edi
je near ptr loc_79723f
loc_7974d0:
mov ecx, dword ptr [ebp - 4]
push esi
call near ptr sub_7931f4
push dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_7931f4
loc_7974e4:
mov ecx, dword ptr [ebp - 8]
cmp ecx, edi
je short loc_7974f1
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7974f1:
mov esi, dword ptr [ebp - 01Ch]
cmp esi, dword ptr [ebp - 010h]
je short loc_79750a
cmp esi, dword ptr [ebp - 014h]
je short loc_79750a
cmp esi, edi
je short loc_79750a
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_79750a:
mov ecx, dword ptr [ebp - 020h]
cmp ecx, dword ptr [ebp - 010h]
je short loc_797525
cmp ecx, dword ptr [ebp - 014h]
je short loc_797525
cmp ecx, esi
je short loc_797525
cmp ecx, edi
je short loc_797525
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_797525:
mov eax, dword ptr [ebp - 0Ch]
pop esi
loc_797529:
pop edi
pop ebx
leave
ret 0Ch
loc_79752f:
push dword ptr [ebp + 010h]
call near ptr sub_781f55
jmp near ptr loc_7974b8
.text ends
end

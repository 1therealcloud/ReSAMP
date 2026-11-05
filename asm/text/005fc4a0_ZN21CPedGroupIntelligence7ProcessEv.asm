.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern sub_4ae100:near
extern sub_5f7760:near
extern sub_5f77a0:near
extern sub_5f7800:near
extern sub_5f87a0:near
extern sub_5fc440:near
public _ZN21CPedGroupIntelligence7ProcessEv
public loc_5fc4d8
public loc_5fc4e5
public loc_5fc4f8
public loc_5fc4fe
public loc_5fc521
public loc_5fc540
public loc_5fc55f
public loc_5fc57e
public loc_5fc59d
public loc_5fc5bc
public loc_5fc5e1
public loc_5fc606
public loc_5fc60e
public loc_5fc620
public loc_5fc630
public loc_5fc63c
public loc_5fc670
public loc_5fc67c
public loc_5fc692
public loc_5fc69f
public loc_5fc6e0
public loc_5fc6f0
public loc_5fc72f
public loc_5fc73c
public loc_5fc755
public loc_5fc768
public loc_5fc78c
public loc_5fc792
public loc_5fc7a7
public loc_5fc7c4
public loc_5fc7d9
.text segment byte public use32 'CODE'
_ZN21CPedGroupIntelligence7ProcessEv:
push ecx
push ebx
push ebp
push esi
push edi
mov esi, ecx
call near ptr sub_5f87a0
mov edi, dword ptr [esi]
mov eax, dword ptr [esi + 4]
xor ebx, ebx
add edi, 8
cmp eax, ebx
je short loc_5fc4fe
cmp dword ptr [esi + 0290h], ebx
jne short loc_5fc4fe
mov ecx, esi
call near ptr sub_5f7760
test al, al
je short loc_5fc4d8
mov ecx, esi
call near ptr sub_5f77a0
test al, al
jne short loc_5fc4fe
loc_5fc4d8:
mov ecx, dword ptr [esi + 4]
cmp ecx, ebx
je short loc_5fc4e5
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5fc4e5:
mov ecx, dword ptr [esi + 0294h]
cmp ecx, ebx
mov dword ptr [esi + 4], ebx
je short loc_5fc4f8
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc4f8:
mov dword ptr [esi + 0294h], ebx
loc_5fc4fe:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [esi + 0Ch]
xor al, al
cmp ecx, edx
je short loc_5fc521
mov dword ptr [esi + 0Ch], ecx
mov eax, dword ptr [edi + 4]
mov dword ptr [esi + 0ACh], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr [esi + 01ECh], ecx
mov al, 1
loc_5fc521:
mov ecx, dword ptr [edi + 8]
cmp ecx, dword ptr [esi + 020h]
je short loc_5fc540
mov dword ptr [esi + 020h], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr [esi + 0C0h], edx
mov eax, dword ptr [edi + 8]
mov dword ptr [esi + 0200h], eax
mov al, 1
loc_5fc540:
mov ecx, dword ptr [edi + 0Ch]
cmp ecx, dword ptr [esi + 034h]
je short loc_5fc55f
mov dword ptr [esi + 034h], ecx
mov ecx, dword ptr [edi + 0Ch]
mov dword ptr [esi + 0D4h], ecx
mov edx, dword ptr [edi + 0Ch]
mov dword ptr [esi + 0214h], edx
mov al, 1
loc_5fc55f:
mov ecx, dword ptr [edi + 010h]
cmp ecx, dword ptr [esi + 048h]
je short loc_5fc57e
mov dword ptr [esi + 048h], ecx
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 0E8h], eax
mov ecx, dword ptr [edi + 010h]
mov dword ptr [esi + 0228h], ecx
mov al, 1
loc_5fc57e:
mov ecx, dword ptr [edi + 014h]
cmp ecx, dword ptr [esi + 05Ch]
je short loc_5fc59d
mov dword ptr [esi + 05Ch], ecx
mov edx, dword ptr [edi + 014h]
mov dword ptr [esi + 0FCh], edx
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 023Ch], eax
mov al, 1
loc_5fc59d:
mov ecx, dword ptr [edi + 018h]
cmp ecx, dword ptr [esi + 070h]
je short loc_5fc5bc
mov dword ptr [esi + 070h], ecx
mov ecx, dword ptr [edi + 018h]
mov dword ptr [esi + 0110h], ecx
mov edx, dword ptr [edi + 018h]
mov dword ptr [esi + 0250h], edx
mov al, 1
loc_5fc5bc:
mov ecx, dword ptr [edi + 01Ch]
cmp ecx, dword ptr [esi + 084h]
je short loc_5fc5e1
mov dword ptr [esi + 084h], ecx
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [esi + 0124h], eax
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 0264h], ecx
mov al, 1
loc_5fc5e1:
mov ecx, dword ptr [edi + 020h]
cmp ecx, dword ptr [esi + 098h]
je short loc_5fc606
mov dword ptr [esi + 098h], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr [esi + 0138h], edx
mov eax, dword ptr [edi + 020h]
mov dword ptr [esi + 0278h], eax
jmp short loc_5fc60e
loc_5fc606:
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_5fc69f
loc_5fc60e:
mov ecx, dword ptr [esi + 0290h]
cmp ecx, ebx
je short loc_5fc620
mov edx, dword ptr [ecx]
push esi
call dword ptr [edx + 4]
jmp short loc_5fc69f
loc_5fc620:
lea edi, [esi + 01F0h]
mov ebp, 8
jmp short loc_5fc630
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5fc630:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_5fc63c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5fc63c:
mov dword ptr [edi], ebx
add edi, 014h
dec ebp
jne short loc_5fc630
mov ecx, dword ptr [esi + 028Ch]
mov eax, dword ptr [esi]
mov edx, dword ptr [ecx]
push ebx
push eax
call dword ptr [edx]
mov ecx, esi
call near ptr sub_5f7800
cmp dword ptr [esi + 4], ebx
je short loc_5fc69f
cmp dword ptr [esi + 0294h], ebx
je short loc_5fc692
lea edi, [esi + 010h]
mov ebp, 8
mov edi, edi
loc_5fc670:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_5fc67c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc67c:
mov dword ptr [edi], ebx
add edi, 014h
dec ebp
jne short loc_5fc670
mov ecx, dword ptr [esi + 0294h]
mov eax, dword ptr [ecx]
push esi
call dword ptr [eax + 4]
jmp short loc_5fc69f
loc_5fc692:
mov ecx, esi
call near ptr sub_5fc440
mov dword ptr [esi + 0294h], eax
loc_5fc69f:
mov eax, dword ptr [esi + 8]
xor ebp, ebp
cmp eax, ebx
je near ptr loc_5fc768
mov edx, dword ptr [esi + 4]
cmp edx, ebx
je short loc_5fc72f
mov ecx, dword ptr [eax + 010h]
mov edi, dword ptr [edx + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
mov edx, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 010h], eax
call dword ptr [edx + 4]
mov ecx, dword ptr [esp + 010h]
cmp ecx, eax
jne short loc_5fc6e0
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 03Ch]
test al, al
je short loc_5fc6f0
loc_5fc6e0:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
push eax
call near ptr sub_4ae100
test al, al
jne short loc_5fc72f
loc_5fc6f0:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
mov edi, dword ptr [ecx + 010h]
mov ecx, dword ptr [edx + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov edx, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 010h], eax
call dword ptr [edx + 4]
mov ecx, dword ptr [esp + 010h]
cmp eax, ecx
jne short loc_5fc768
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 03Ch]
test al, al
je short loc_5fc768
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
mov ebp, eax
jmp short loc_5fc768
loc_5fc72f:
mov ecx, dword ptr [esi + 4]
cmp ecx, ebx
je short loc_5fc73c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc73c:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0294h]
cmp ecx, ebx
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ebx
je short loc_5fc755
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc755:
mov ecx, esi
mov dword ptr [esi + 0294h], ebx
call near ptr sub_5fc440
mov dword ptr [esi + 0294h], eax
loc_5fc768:
mov ecx, dword ptr [esi + 0290h]
cmp ecx, ebx
je short loc_5fc792
mov eax, dword ptr [ecx]
push esi
call dword ptr [eax + 8]
test eax, eax
jne short loc_5fc792
mov ecx, dword ptr [esi + 0290h]
cmp ecx, ebx
je short loc_5fc78c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc78c:
mov dword ptr [esi + 0290h], ebx
loc_5fc792:
mov ecx, dword ptr [esi + 8]
cmp ecx, ebx
je short loc_5fc7a7
cmp dword ptr [esi + 4], ecx
je short loc_5fc7a7
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 8], ebx
loc_5fc7a7:
cmp dword ptr [esi + 0290h], ebx
jne short loc_5fc7c4
cmp dword ptr [esi + 4], ebx
je short loc_5fc7c4
mov ecx, dword ptr [esi + 0294h]
cmp ecx, ebx
je short loc_5fc7c4
mov edx, dword ptr [ecx]
push esi
call dword ptr [edx + 8]
loc_5fc7c4:
cmp ebp, ebx
je short loc_5fc7d9
push ebp
mov ecx, esi
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
mov eax, dword ptr [ebp]
push 1
mov ecx, ebp
call dword ptr [eax]
loc_5fc7d9:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern aCannotMapThisD:byte
extern aShaderCannotCo:byte
extern sub_784bd1:near
extern sub_7899a1:near
extern sub_7a2caa:near
extern sub_7a316c:near
public sub_7a5345
public loc_7a5367
public loc_7a5380
public loc_7a53b7
public loc_7a53d9
public loc_7a53dd
public loc_7a53e0
public loc_7a53f6
public loc_7a542b
public loc_7a5434
public loc_7a5461
public loc_7a54cb
public loc_7a54ff
public loc_7a550d
public loc_7a551b
public loc_7a552f
public loc_7a5545
public loc_7a554f
public loc_7a5563
public loc_7a556c
public loc_7a5584
public loc_7a5588
public loc_7a5592
public loc_7a55a1
public loc_7a55b0
public loc_7a55b9
public loc_7a55dd
public loc_7a55e0
public loc_7a55e4
.text segment byte public use32 'CODE'
sub_7a5345:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
push esi
mov esi, ecx
xor ebx, ebx
cmp dword ptr [esi + 088h], 4
mov dword ptr [ebp - 0Ch], ebx
je short loc_7a5367
mov eax, 080004005h
jmp near ptr loc_7a55e0
loc_7a5367:
push edi
xor eax, eax
lea edi, [ebp - 01Ch]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp - 02Ch]
stosd
stosd
stosd
mov dword ptr [ebp - 4], ebx
stosd
mov dword ptr [ebp - 8], ebx
loc_7a5380:
mov eax, dword ptr [esi + 0144h]
lea ecx, [eax + ebx*4]
mov eax, dword ptr [ecx]
test eax, eax
je short loc_7a53e0
mov edx, dword ptr [eax]
test edx, edx
je short loc_7a53e0
mov edi, edx
and edi, 0FF000000h
cmp edi, 0E1000000h
je short loc_7a53d9
xor ebx, ebx
cmp edi, 034000000h
je short loc_7a53b7
and edx, 0FFFFFFh
mov ebx, edx
loc_7a53b7:
mov edx, dword ptr [eax + 8]
mov edx, dword ptr [edx + ebx*4]
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [edi + edx*4]
mov edx, dword ptr [edx]
cmp edx, dword ptr [esi + 060h]
mov ebx, dword ptr [ebp - 8]
jne short loc_7a53d9
mov edx, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov dword ptr [ebp + edx*4 - 02Ch], eax
jmp short loc_7a53dd
loc_7a53d9:
mov dword ptr [ebp + ebx*4 - 01Ch], eax
loc_7a53dd:
and dword ptr [ecx], 0
loc_7a53e0:
inc ebx
cmp ebx, dword ptr [esi + 088h]
mov dword ptr [ebp - 8], ebx
jb short loc_7a5380
xor edi, edi
cmp dword ptr [esi + 088h], edi
jbe short loc_7a5434
loc_7a53f6:
mov eax, dword ptr [esi + 0140h]
lea eax, [eax + edi*4]
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_7a542b
mov edx, dword ptr [ecx]
test edx, edx
je short loc_7a542b
and edx, 0FF000000h
cmp edx, 0E1000000h
je short loc_7a542b
lea edx, [ebp + edi*4 - 01Ch]
cmp dword ptr [edx], 0
jne near ptr loc_7a55e4
and dword ptr [eax], 0
mov dword ptr [edx], ecx
loc_7a542b:
inc edi
cmp edi, dword ptr [esi + 088h]
jb short loc_7a53f6
loc_7a5434:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0101h
jbe short loc_7a5461
push 1
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 4]
lea eax, [ebp - 02Ch]
push eax
mov ecx, esi
call near ptr sub_7a316c
mov ebx, eax
test ebx, ebx
jl near ptr loc_7a5588
loc_7a5461:
push 2
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 4]
lea eax, [ebp - 02Ch]
push eax
mov ecx, esi
call near ptr sub_7a316c
mov ebx, eax
test ebx, ebx
jl near ptr loc_7a5588
push 3
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 4]
lea eax, [ebp - 02Ch]
push eax
mov ecx, esi
call near ptr sub_7a316c
mov ebx, eax
test ebx, ebx
jl near ptr loc_7a5588
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 4]
lea eax, [ebp - 02Ch]
push eax
mov ecx, esi
call near ptr sub_7a2caa
mov ebx, eax
test ebx, ebx
jl near ptr loc_7a5588
and dword ptr [ebp - 4], 0
cmp dword ptr [esi + 088h], 0
mov edi, 080004005h
jbe short loc_7a550d
loc_7a54cb:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + eax*4 - 02Ch]
test eax, eax
je short loc_7a54ff
mov ecx, dword ptr [esi + 030h]
and ecx, 0FFh
push ecx
push offset aCannotMapThisD
push 011ABh
push dword ptr [eax + 034h]
mov ebx, edi
push esi
call near ptr sub_7899a1
add esp, 014h
mov dword ptr [ebp - 0Ch], 1
loc_7a54ff:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 088h]
jb short loc_7a54cb
loc_7a550d:
cmp ebx, edi
je short loc_7a5584
xor edi, edi
cmp dword ptr [esi + 088h], edi
jbe short loc_7a5545
loc_7a551b:
mov eax, dword ptr [esi + 0144h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_7a552f
push 1
call near ptr sub_784bd1
loc_7a552f:
mov ecx, dword ptr [ebp + edi*4 - 01Ch]
mov eax, dword ptr [esi + 0144h]
mov dword ptr [eax + edi*4], ecx
inc edi
cmp edi, dword ptr [esi + 088h]
jb short loc_7a551b
loc_7a5545:
xor edi, edi
cmp dword ptr [esi + 0134h], edi
jbe short loc_7a556c
loc_7a554f:
mov eax, dword ptr [esi + 0140h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_7a5563
push 1
call near ptr sub_784bd1
loc_7a5563:
inc edi
cmp edi, dword ptr [esi + 0134h]
jb short loc_7a554f
loc_7a556c:
lea edi, [esi + 0140h]
push dword ptr [edi]
call near ptr _ZdlPv
xor ebx, ebx
pop ecx
mov dword ptr [edi], ebx
mov dword ptr [esi + 0134h], ebx
loc_7a5584:
test ebx, ebx
jge short loc_7a55dd
loc_7a5588:
xor edi, edi
cmp dword ptr [esi + 088h], edi
jbe short loc_7a55b9
loc_7a5592:
mov ecx, dword ptr [ebp + edi*4 - 01Ch]
test ecx, ecx
je short loc_7a55a1
push 1
call near ptr sub_784bd1
loc_7a55a1:
mov ecx, dword ptr [ebp + edi*4 - 02Ch]
test ecx, ecx
je short loc_7a55b0
push 1
call near ptr sub_784bd1
loc_7a55b0:
inc edi
cmp edi, dword ptr [esi + 088h]
jb short loc_7a5592
loc_7a55b9:
cmp dword ptr [ebp - 0Ch], 0
jne short loc_7a55dd
mov eax, dword ptr [esi + 030h]
and eax, 0FFh
push eax
push offset aShaderCannotCo
push 011ABh
push 0
push esi
call near ptr sub_7899a1
add esp, 014h
loc_7a55dd:
mov eax, ebx
pop edi
loc_7a55e0:
pop esi
pop ebx
leave
ret
loc_7a55e4:
mov ebx, 080004005h
jmp short loc_7a5588
.text ends
end

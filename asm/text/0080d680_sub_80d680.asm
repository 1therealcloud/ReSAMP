.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAmdIsbetter:byte
extern aAuthenticamd_0:byte
extern aGenuineintel_0:byte
extern aIntelPentiumIi:byte
extern unk_8e26e4:byte
extern unk_8e26e8:byte
extern unk_8e26ec:byte
extern unk_8e26f0:byte
extern unk_8e26f4:byte
extern unk_8e26f6:byte
extern unk_8e26f8:byte
extern unk_8e26fc:byte
extern unk_8e2700:byte
extern unk_8e2704:byte
extern unk_8e2708:byte
extern unk_8e270a:byte
extern unk_8e270c:byte
extern unk_8e2710:byte
extern unk_8e2712:byte
extern unk_8e2714:byte
extern unk_8e2718:byte
extern unk_8e271c:byte
extern unk_8e2720:byte
extern unk_8e2724:byte
extern unk_8e2728:byte
extern unk_8e272a:byte
extern unk_8e274c:byte
extern unk_8e2750:byte
extern unk_8e2754:byte
extern unk_8e2758:byte
extern unk_8e2774:byte
extern unk_8e2778:byte
extern unk_8e277c:byte
extern unk_8e2780:byte
extern unk_8e2784:byte
extern unk_8e2788:byte
extern unk_8e278c:byte
extern unk_8e2790:byte
extern unk_8e2794:byte
extern unk_8e2798:byte
extern unk_8e279c:byte
extern unk_8e27a0:byte
extern unk_8e27a4:byte
extern unk_8e27a8:byte
extern unk_8e27ac:byte
extern unk_8e27b0:byte
extern unk_8e27b4:byte
extern unk_8e27b8:byte
extern unk_8e27bc:byte
extern unk_8e27c0:byte
extern unk_8e27c4:byte
extern unk_8e27c8:byte
extern unk_8e27cc:byte
extern unk_8e27d0:byte
extern unk_8e27d4:byte
extern unk_8e27d8:byte
extern unk_8e27dc:byte
extern unk_8e27e0:byte
extern unk_8e27e4:byte
extern unk_8e27e8:byte
extern unk_8e27ec:byte
public sub_80d680
public loc_80d6af
public loc_80d714
public loc_80d71e
public loc_80d730
public loc_80d753
public loc_80d791
public loc_80d7bf
public loc_80d7cc
public loc_80d7e4
public loc_80d819
public loc_80d83c
public loc_80d875
public loc_80d8aa
public loc_80d8c5
public loc_80d8fa
public loc_80d92d
public loc_80d959
public loc_80d98e
public loc_80d9a6
public loc_80d9d0
public loc_80d9f8
public loc_80da22
public loc_80da4e
public loc_80da71
public loc_80da9d
public loc_80dab8
public loc_80dadb
public loc_80dafe
public loc_80db1f
public loc_80db4b
public loc_80db5c
public loc_80db64
public loc_80db78
public loc_80db84
public loc_80db9c
public loc_80dba8
public loc_80dbb8
public loc_80dbcc
.text segment byte public use32 'CODE'
sub_80d680:
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr [ebp + 8]
push ebx
xor ecx, ecx
push esi
push edi
mov byte ptr [eax], cl
mov dword ptr [ebp - 8], ecx
push ebx
pushf
pop eax
mov ebx, eax
xor eax, 0200000h
push eax
popf
pushf
pop eax
xor eax, ebx
je short loc_80d6af
mov dword ptr [ebp - 8], 1
loc_80d6af:
push ebx
popf
pop ebx
cmp dword ptr [ebp - 8], ecx
db 0Fh,084h,0A0h,04h,00h,00h ; je 0x80db5c
mov dword ptr [ebp - 8], ecx
mov eax, 080000000h
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
cmp eax, 080000004h
jb short loc_80d730
mov edi, dword ptr [ebp + 8]
mov eax, 080000002h
cpuid
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 8], ecx
mov dword ptr [edi + 0Ch], edx
mov eax, 080000003h
cpuid
mov dword ptr [edi + 010h], eax
mov dword ptr [edi + 014h], ebx
mov dword ptr [edi + 018h], ecx
mov dword ptr [edi + 01Ch], edx
mov eax, 080000004h
cpuid
mov dword ptr [edi + 020h], eax
mov dword ptr [edi + 024h], ebx
mov dword ptr [edi + 028h], ecx
mov dword ptr [edi + 02Ch], edx
mov byte ptr [edi + 030h], 0
xor edx, edx
loc_80d714:
mov al, byte ptr [edi + edx*1]
cmp al, 020h
jne short loc_80d71e
inc edx
jmp short loc_80d714
loc_80d71e:
test edx, edx
je short loc_80d753
lea esi, [edi + edx*1]
mov ecx, 031h
sub ecx, edx
rep movsb
jmp short loc_80d753
loc_80d730:
mov eax, 0
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov byte ptr [eax + 0Ch], 0
mov dword ptr [ebp - 8], 1
loc_80d753:
mov eax, dword ptr [ebp - 8]
xor ecx, ecx
cmp eax, ecx
db 0Fh,084h,0FCh,03h,00h,00h ; je 0x80db5c
lea edx, [ebp - 4]
lea eax, [ebp - 8]
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 0Ch], ecx
push ebx
pushf
pop eax
mov ebx, eax
xor eax, 0200000h
push eax
popf
pushf
pop eax
xor eax, ebx
je short loc_80d791
mov dword ptr [ebp - 0Ch], 1
loc_80d791:
push ebx
popf
pop ebx
cmp dword ptr [ebp - 0Ch], ecx
je short loc_80d7e4
mov eax, 080000000h
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
cmp eax, 080000001h
jb short loc_80d7bf
mov eax, 080000001h
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
test eax, eax
jne short loc_80d7cc
loc_80d7bf:
mov eax, 1
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
loc_80d7cc:
mov ebx, eax
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 010h]
shr eax, 8
shr ebx, 4
and eax, 0Fh
and ebx, 0Fh
mov dword ptr [esi], eax
mov dword ptr [edi], ebx
loc_80d7e4:
mov eax, dword ptr [ebp + 8]
mov ecx, 3
mov edi, offset aGenuineintel_0
mov esi, eax
xor edx, edx
repe cmpsd
db 0Fh,085h,0D3h,01h,00h,00h ; jne 0x80d9d0
mov ecx, dword ptr [ebp - 8]
add ecx, -4
cmp ecx, 0Bh
db 0Fh,087h,050h,03h,00h,00h ; ja 0x80db5c
db 08Ah,091h ; mov dl, byte ptr [ecx + 0x80db78]
dd offset loc_80db78
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x80db64]
dd offset loc_80db64
loc_80d819:
mov ecx, dword ptr ds:[unk_8e27e4]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e27e8]
mov dword ptr [eax + 4], edx
mov cx, word ptr ds:[unk_8e27ec]
mov word ptr [eax + 8], cx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d83c:
mov ecx, dword ptr [ebp - 4]
cmp ecx, 4
je short loc_80d875
cmp ecx, 8
je short loc_80d875
mov edx, dword ptr ds:[unk_8e27d4]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e27d8]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_8e27dc]
mov dword ptr [eax + 8], edx
mov cx, word ptr ds:[unk_8e27e0]
mov word ptr [eax + 0Ch], cx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d875:
mov edx, dword ptr ds:[unk_8e27c0]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e27c4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_8e27c8]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr ds:[unk_8e27cc]
mov dword ptr [eax + 0Ch], ecx
mov dx, word ptr ds:[unk_8e27d0]
mov word ptr [eax + 010h], dx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d8aa:
mov ecx, dword ptr [ebp - 4]
cmp ecx, 0Ah
db 0Fh,087h,0A6h,02h,00h,00h ; ja 0x80db5c
xor edx, edx
db 08Ah,091h ; mov dl, byte ptr [ecx + 0x80db9c]
dd offset loc_80db9c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x80db84]
dd offset loc_80db84
loc_80d8c5:
mov ecx, dword ptr ds:[unk_8e27ac]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e27b0]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_8e27b4]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_8e27b8]
mov dword ptr [eax + 0Ch], edx
mov cx, word ptr ds:[unk_8e27bc]
mov word ptr [eax + 010h], cx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d8fa:
mov edx, dword ptr ds:[unk_8e2798]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e279c]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_8e27a0]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr ds:[unk_8e27a4]
mov dword ptr [eax + 0Ch], ecx
mov dl, byte ptr ds:[unk_8e27a8]
mov byte ptr [eax + 010h], dl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d92d:
mov ecx, dword ptr ds:[unk_8e2788]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e278c]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_8e2790]
mov dword ptr [eax + 8], ecx
mov dx, word ptr ds:[unk_8e2794]
mov word ptr [eax + 0Ch], dx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d959:
mov ecx, dword ptr ds:[unk_8e2774]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e2778]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr ds:[unk_8e277c]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr ds:[unk_8e2780]
mov dword ptr [eax + 0Ch], edx
mov cx, word ptr ds:[unk_8e2784]
mov word ptr [eax + 010h], cx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d98e:
mov ecx, 5
mov esi, offset aIntelPentiumIi
mov edi, eax
rep movsd
movsw
movsb
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d9a6:
mov edx, dword ptr ds:[unk_8e274c]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e2750]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr ds:[unk_8e2754]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr ds:[unk_8e2758]
mov dword ptr [eax + 0Ch], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80d9d0:
mov ecx, 3
mov edi, offset aAuthenticamd_0
mov esi, eax
xor edx, edx
repe cmpsd
je short loc_80d9f8
mov ecx, 3
mov edi, offset aAmdIsbetter
mov esi, eax
xor edx, edx
repe cmpsd
db 0Fh,085h,064h,01h,00h,00h ; jne 0x80db5c
loc_80d9f8:
mov ecx, dword ptr [ebp - 8]
sub ecx, 4
db 0Fh,084h,047h,01h,00h,00h ; je 0x80db4b
dec ecx
db 0Fh,084h,092h,00h,00h,00h ; je 0x80da9d
dec ecx
db 0Fh,085h,04Ah,01h,00h,00h ; jne 0x80db5c
mov ecx, dword ptr [ebp - 4]
dec ecx
cmp ecx, 3
db 077h,056h ; ja 0x80da71
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x80dba8]
dd offset loc_80dba8
loc_80da22:
mov edx, dword ptr ds:[unk_8e2720]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e2724]
mov dword ptr [eax + 4], ecx
mov dx, word ptr ds:[unk_8e2728]
mov word ptr [eax + 8], dx
mov cl, byte ptr ds:[unk_8e272a]
mov byte ptr [eax + 0Ah], cl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80da4e:
mov edx, dword ptr ds:[unk_8e2714]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e2718]
mov dword ptr [eax + 4], ecx
mov dx, word ptr ds:[unk_8e271c]
mov word ptr [eax + 8], dx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80da71:
mov ecx, dword ptr ds:[unk_8e2720]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e2724]
mov dword ptr [eax + 4], edx
mov cx, word ptr ds:[unk_8e2728]
mov word ptr [eax + 8], cx
mov dl, byte ptr ds:[unk_8e272a]
mov byte ptr [eax + 0Ah], dl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80da9d:
mov ecx, dword ptr [ebp - 4]
cmp ecx, 0Dh
db 0Fh,087h,0B3h,00h,00h,00h ; ja 0x80db5c
xor edx, edx
db 08Ah,091h ; mov dl, byte ptr [ecx + 0x80dbcc]
dd offset loc_80dbcc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x80dbb8]
dd offset loc_80dbb8
loc_80dab8:
mov ecx, dword ptr ds:[unk_8e270c]
mov dword ptr [eax], ecx
mov dx, word ptr ds:[unk_8e2710]
mov word ptr [eax + 4], dx
mov cl, byte ptr ds:[unk_8e2712]
mov byte ptr [eax + 6], cl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80dadb:
mov edx, dword ptr ds:[unk_8e2704]
mov dword ptr [eax], edx
mov cx, word ptr ds:[unk_8e2708]
mov word ptr [eax + 4], cx
mov dl, byte ptr ds:[unk_8e270a]
mov byte ptr [eax + 6], dl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80dafe:
mov ecx, dword ptr ds:[unk_8e26f8]
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[unk_8e26fc]
mov dword ptr [eax + 4], edx
mov cl, byte ptr ds:[unk_8e2700]
mov byte ptr [eax + 8], cl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80db1f:
mov edx, dword ptr ds:[unk_8e26ec]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e26f0]
mov dword ptr [eax + 4], ecx
mov dx, word ptr ds:[unk_8e26f4]
mov word ptr [eax + 8], dx
mov cl, byte ptr ds:[unk_8e26f6]
mov byte ptr [eax + 0Ah], cl
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80db4b:
mov edx, dword ptr ds:[unk_8e26e4]
mov dword ptr [eax], edx
mov ecx, dword ptr ds:[unk_8e26e8]
mov dword ptr [eax + 4], ecx
loc_80db5c:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
nop
loc_80db64:
dd offset loc_80d819
dd offset loc_80d83c
dd offset loc_80d8aa
dd offset loc_80d9a6
dd offset loc_80db5c
loc_80db78:
db 00h,01h,02h,04h,04h,04h,04h,04h,04h,04h,04h,03h
loc_80db84:
dd offset loc_80d8c5
dd offset loc_80d8fa
dd offset loc_80d92d
dd offset loc_80d959
dd offset loc_80d98e
dd offset loc_80db5c
loc_80db9c:
db 00h,00h,05h,01h,05h,01h,02h,03h,03h,05h,04h,090h
loc_80dba8:
dd offset loc_80da22
dd offset loc_80da22
dd offset loc_80da4e
dd offset loc_80da71
loc_80dbb8:
dd offset loc_80dab8
dd offset loc_80dadb
dd offset loc_80dafe
dd offset loc_80db1f
dd offset loc_80db5c
loc_80dbcc:
db 00h,00h,00h,00h,01h,01h,01h,01h,02h,03h,04h,04h,04h,03h,090h,090h
db 090h,090h,090h,090h
.text ends
end

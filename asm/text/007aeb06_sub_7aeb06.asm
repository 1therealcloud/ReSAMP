.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aCannotMatchLer:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_789a10:near
extern sub_7ad316:near
extern unk_881ef8:byte
extern unk_881f58:byte
public sub_7aeb06
public loc_7aeb9a
public loc_7aebb0
public loc_7aebc1
public loc_7aec0e
public loc_7aec2e
public loc_7aec30
public loc_7aed1a
public loc_7aed26
public loc_7aed2b
public loc_7aed3b
public loc_7aed75
public loc_7aed7e
public loc_7aed84
public loc_7aed99
public loc_7aed9c
public loc_7aeda1
public loc_7aeda8
public loc_7aedaa
public loc_7aedb6
public loc_7aedd0
public loc_7aedff
public loc_7aee06
public loc_7aee13
public loc_7aee2c
.text segment byte public use32 'CODE'
sub_7aeb06:
push ebp
mov ebp, esp
sub esp, 0110h
push ebx
push esi
push edi
and dword ptr [ebp - 0Ch], 0
and dword ptr [ebp - 030h], 0
mov edi, ecx
mov eax, dword ptr [edi + 098h]
mov esi, dword ptr [eax]
and esi, 0FFFFFFh
push esi
lea ecx, [ebp - 030h]
push ecx
lea ecx, [ebp - 0110h]
push ecx
lea ecx, [ebp - 0Ch]
push ecx
lea ecx, [ebp - 070h]
push ecx
xor ebx, ebx
push offset unk_881ef8
inc ebx
push eax
mov ecx, edi
mov dword ptr [ebp - 020h], edi
mov dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 028h], 2
mov dword ptr [ebp - 024h], 3
mov dword ptr [ebp - 018h], esi
call near ptr sub_7ad316
test eax, eax
je short loc_7aeb9a
push esi
lea eax, [ebp - 030h]
push eax
lea eax, [ebp - 0110h]
push eax
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 070h]
push eax
push offset unk_881f58
push dword ptr [edi + 098h]
mov ecx, edi
call near ptr sub_7ad316
test eax, eax
je short loc_7aeb9a
mov eax, ebx
jmp near ptr loc_7aed9c
loc_7aeb9a:
and dword ptr [ebp - 014h], 0
lea eax, [ebp - 0110h]
mov dword ptr [ebp - 010h], eax
lea eax, [ebp - 0100h]
mov dword ptr [ebp - 01Ch], eax
loc_7aebb0:
and dword ptr [ebp - 8], 0
test esi, esi
jbe short loc_7aec0e
mov eax, dword ptr [ebp - 010h]
mov edx, dword ptr [edi + 014h]
mov dword ptr [ebp - 4], eax
loc_7aebc1:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [edx + eax*4]
mov ecx, dword ptr [ebp + ecx*4 - 0E0h]
mov ecx, dword ptr [edx + ecx*4]
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [ecx]
jne short loc_7aec0e
mov ebx, dword ptr [eax + 4]
cmp ebx, dword ptr [ecx + 4]
jne short loc_7aec0e
mov ebx, dword ptr [eax + 8]
cmp ebx, dword ptr [ecx + 8]
jne short loc_7aec0e
mov ebx, dword ptr [eax + 0Ch]
cmp ebx, dword ptr [ecx + 0Ch]
jne short loc_7aec0e
mov ecx, dword ptr [ecx + 020h]
xor ecx, dword ptr [eax + 020h]
cmp ecx, 080000h
jne short loc_7aec0e
inc dword ptr [ebp - 8]
add dword ptr [ebp - 4], 4
cmp dword ptr [ebp - 8], esi
jb short loc_7aebc1
loc_7aec0e:
cmp dword ptr [ebp - 8], esi
jne near ptr loc_7aed84
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7aec2e
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_7aec30
loc_7aec2e:
xor ebx, ebx
loc_7aec30:
test ebx, ebx
je near ptr loc_7aeda1
push 0
push esi
lea eax, [esi + esi*2]
push eax
mov eax, esi
and eax, 0FFFFFFh
or eax, 0F1000000h
push eax
mov ecx, ebx
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp - 4], eax
mov ecx, ebx
jl near ptr loc_7aedaa
push dword ptr [edi + 098h]
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_7aeda8
mov edx, dword ptr [edi + 098h]
mov edi, dword ptr [ebx + 010h]
mov eax, esi
mov esi, dword ptr [edx + 010h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov ecx, eax
shr ecx, 2
lea esi, [ebp - 0F0h]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp - 01Ch]
add edi, eax
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 018h]
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
shl edx, 3
add edi, edx
mov ecx, eax
shr ecx, 2
and dword ptr [ebp - 8], 0
lea esi, [ebp - 0E0h]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 020h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ecx]
mov ecx, dword ptr [edx + ecx*1]
mov edi, dword ptr [eax + edi*4]
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edx]
cmp ecx, dword ptr [edi]
jne short loc_7aed1a
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [edi + 8]
je short loc_7aed2b
mov edx, dword ptr [ebp - 4]
loc_7aed1a:
cmp ecx, dword ptr [eax]
jne short loc_7aed26
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [eax + 8]
je short loc_7aed2b
loc_7aed26:
cmp ecx, dword ptr [esi + 060h]
je short loc_7aed3b
loc_7aed2b:
test byte ptr [esi + 093h], 1
jne short loc_7aed3b
mov dword ptr [ebp - 8], 1
loc_7aed3b:
mov eax, dword ptr [esi]
push 0
push ebx
mov ecx, esi
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7aed75
cmp dword ptr [ebp - 8], eax
jne short loc_7aed75
mov eax, dword ptr [ebp - 070h]
mov ecx, dword ptr [eax]
and dword ptr [eax], 0
push dword ptr [esi + 094h]
mov eax, dword ptr [esi]
mov dword ptr [ebp - 4], ecx
push ebx
mov ecx, esi
call dword ptr [eax + 034h]
test eax, eax
je short loc_7aedb6
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 070h]
mov dword ptr [ecx], eax
jmp short loc_7aed7e
loc_7aed75:
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_7aed7e:
mov edi, dword ptr [ebp - 020h]
mov esi, dword ptr [ebp - 018h]
loc_7aed84:
inc dword ptr [ebp - 014h]
add dword ptr [ebp - 010h], 010h
sub dword ptr [ebp - 01Ch], 010h
cmp dword ptr [ebp - 014h], 2
jb near ptr loc_7aebb0
loc_7aed99:
xor eax, eax
inc eax
loc_7aed9c:
pop edi
pop esi
pop ebx
leave
ret
loc_7aeda1:
mov eax, 08007000Eh
jmp short loc_7aed9c
loc_7aeda8:
mov ecx, ebx
loc_7aedaa:
push 1
call near ptr sub_784bd1
mov eax, dword ptr [ebp - 4]
jmp short loc_7aed9c
loc_7aedb6:
test byte ptr [esi + 093h], 1
je short loc_7aedff
test byte ptr [edi + 021h], 2
jne short loc_7aedff
mov eax, dword ptr [edi + 018h]
test al, 4
je short loc_7aedd0
test al, 010h
jne short loc_7aedff
loc_7aedd0:
push 1
mov ecx, ebx
call near ptr sub_784bd1
mov eax, dword ptr [esi + 098h]
push offset aCannotMatchLer
push 0125Fh
push dword ptr [eax + 034h]
push esi
call near ptr sub_789a10
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 070h]
add esp, 010h
mov dword ptr [ecx], eax
jmp short loc_7aed99
loc_7aedff:
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
jbe short loc_7aee13
loc_7aee06:
mov ecx, dword ptr [ebp + eax*4 - 070h]
and dword ptr [ecx], 0
inc eax
cmp eax, dword ptr [ebp - 0Ch]
jb short loc_7aee06
loc_7aee13:
mov ecx, dword ptr [esi + 018h]
lea edi, [esi + 094h]
mov eax, dword ptr [edi]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_7aee2c
push 1
call near ptr sub_784bd1
loc_7aee2c:
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 018h]
mov dword ptr [ecx + eax*4], ebx
xor eax, eax
jmp near ptr loc_7aed9c
.text ends
end

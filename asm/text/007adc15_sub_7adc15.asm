.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7ad316:near
extern unk_8821b8:byte
public sub_7adc15
public loc_7adc98
public loc_7adcad
public loc_7adcd3
public loc_7add2a
public loc_7add50
public loc_7add7d
public loc_7add8b
public loc_7addac
public loc_7addb6
public loc_7addb8
public loc_7adddb
public loc_7ade04
public loc_7ade07
public loc_7ade15
public loc_7ade17
public loc_7ade1c
public loc_7ade34
public loc_7ade37
public loc_7ade45
public loc_7ade5b
public loc_7ade61
public loc_7ade83
public loc_7adf3a
public loc_7adf4a
public loc_7adf62
public loc_7adf71
public loc_7adf8a
public loc_7adf99
public loc_7adf9e
public loc_7adfcf
public loc_7adfd2
.text segment byte public use32 'CODE'
sub_7adc15:
push ebp
mov ebp, esp
sub esp, 013Ch
push ebx
push esi
mov ebx, ecx
mov eax, dword ptr [ebx + 098h]
mov esi, dword ptr [eax]
push edi
and esi, 0FFFFFFh
push esi
lea ecx, [ebp - 05Ch]
push ecx
lea ecx, [ebp - 0FCh]
push ecx
lea ecx, [ebp - 038h]
push ecx
lea ecx, [ebp - 013Ch]
push ecx
xor edi, edi
push offset unk_8821b8
push eax
mov ecx, ebx
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 038h], edi
mov dword ptr [ebp - 05Ch], edi
mov dword ptr [ebp - 058h], 1
mov dword ptr [ebp - 054h], 2
mov dword ptr [ebp - 050h], 3
mov dword ptr [ebp - 020h], esi
call near ptr sub_7ad316
cmp eax, edi
jne near ptr loc_7ade17
lea eax, [ebp - 0FCh]
mov dword ptr [ebp - 030h], eax
lea eax, [ebp - 0ECh]
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 028h], eax
loc_7adc98:
lea eax, [ebp - 0DCh]
mov dword ptr [ebp - 024h], eax
lea eax, [ebp - 0CCh]
mov dword ptr [ebp - 034h], edi
mov dword ptr [ebp - 040h], eax
loc_7adcad:
cmp esi, edi
jbe near ptr loc_7adddb
mov eax, dword ptr [ebp - 040h]
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 024h]
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebp - 028h]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 030h]
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 044h], esi
loc_7adcd3:
mov eax, dword ptr [ebp - 018h]
mov edx, dword ptr [eax]
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [ebp - 01Ch]
mov edi, dword ptr [edi]
mov edi, dword ptr [ecx + edi*4]
mov esi, dword ptr [eax]
mov esi, dword ptr [ecx + esi*4]
mov eax, dword ptr [ebp - 02Ch]
mov eax, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx + 024h], eax
mov dword ptr [ebp - 03Ch], edi
mov edi, dword ptr [esi]
mov dword ptr [ebp - 04Ch], esi
mov esi, dword ptr [ebx + 010h]
mov edi, dword ptr [esi + edi*4]
mov dword ptr [ebp - 048h], edi
mov edi, dword ptr [ebp - 03Ch]
mov edi, dword ptr [edi]
mov esi, dword ptr [esi + edi*4]
mov dword ptr [ebp - 014h], esi
je short loc_7add2a
mov esi, dword ptr [ecx + eax*4]
mov esi, dword ptr [esi + 024h]
mov edi, dword ptr [ebp - 018h]
cmp esi, dword ptr [edi]
je short loc_7add2a
mov edi, dword ptr [edx + 024h]
cmp edi, -1
je short loc_7add50
cmp edi, esi
jne short loc_7add50
loc_7add2a:
mov esi, dword ptr [edx + 020h]
mov edx, dword ptr [ecx + eax*4]
xor esi, 080000h
cmp esi, dword ptr [edx + 020h]
jne short loc_7add50
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx]
mov esi, dword ptr [ebp - 01Ch]
cmp edx, dword ptr [esi]
jne short loc_7add50
xor edx, edx
inc edx
and dword ptr [ebp - 010h], 0
jmp short loc_7addb8
loc_7add50:
mov edx, dword ptr [ebp - 018h]
cmp dword ptr [edx], eax
jne short loc_7addb6
mov edx, dword ptr [ebp - 04Ch]
mov eax, dword ptr [edx + 024h]
mov esi, dword ptr [ebp - 01Ch]
cmp eax, dword ptr [esi]
mov eax, dword ptr [ebp - 03Ch]
je short loc_7add7d
mov esi, dword ptr [eax + 024h]
mov edi, dword ptr [ebp - 0Ch]
cmp esi, dword ptr [edi]
je short loc_7add7d
mov edi, dword ptr [edx + 024h]
cmp edi, -1
je short loc_7add8b
cmp edi, esi
jne short loc_7add8b
loc_7add7d:
mov esi, dword ptr [edx + 020h]
xor esi, 080000h
cmp esi, dword ptr [eax + 020h]
je short loc_7addac
loc_7add8b:
mov esi, dword ptr [ebp - 048h]
test byte ptr [esi + 4], 080h
je short loc_7addb6
mov esi, dword ptr [ebp - 014h]
test byte ptr [esi + 4], 080h
je short loc_7addb6
fld qword ptr [edx + 010h]
fchs
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_7addb6
loc_7addac:
xor eax, eax
inc eax
mov edx, eax
mov dword ptr [ebp - 010h], eax
jmp short loc_7addb8
loc_7addb6:
xor edx, edx
loc_7addb8:
push 4
pop eax
add dword ptr [ebp - 018h], eax
add dword ptr [ebp - 0Ch], eax
add dword ptr [ebp - 02Ch], eax
add dword ptr [ebp - 01Ch], eax
dec dword ptr [ebp - 044h]
jne near ptr loc_7adcd3
xor esi, esi
cmp edx, esi
jne short loc_7ade1c
mov esi, dword ptr [ebp - 020h]
xor edi, edi
loc_7adddb:
inc dword ptr [ebp - 034h]
push 010h
pop eax
sub dword ptr [ebp - 040h], eax
add dword ptr [ebp - 024h], eax
cmp dword ptr [ebp - 034h], 2
jb near ptr loc_7adcad
inc dword ptr [ebp - 8]
sub dword ptr [ebp - 028h], eax
add dword ptr [ebp - 030h], eax
cmp dword ptr [ebp - 8], 2
jb near ptr loc_7adc98
loc_7ade04:
xor edi, edi
inc edi
loc_7ade07:
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
je short loc_7ade15
push 1
call near ptr sub_784bd1
loc_7ade15:
mov eax, edi
loc_7ade17:
pop edi
pop esi
pop ebx
leave
ret
loc_7ade1c:
push 038h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_7ade34
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7ade37
loc_7ade34:
mov dword ptr [ebp - 4], esi
loc_7ade37:
mov ecx, dword ptr [ebp - 4]
cmp ecx, esi
jne short loc_7ade45
mov edi, 08007000Eh
jmp short loc_7ade15
loc_7ade45:
cmp dword ptr [ebp - 010h], esi
je near ptr loc_7adf99
cmp dword ptr [ebp - 8], 1
je near ptr loc_7adf9e
mov esi, dword ptr [ebp - 020h]
loc_7ade5b:
cmp dword ptr [ebp - 8], 0
jne short loc_7ade83
loc_7ade61:
mov ecx, dword ptr [ebp - 4]
push 0
push esi
lea eax, [esi + esi*1]
push eax
mov eax, esi
and eax, 0FFFFFFh
or eax, 021000000h
push eax
call near ptr sub_785202
mov edi, eax
test edi, edi
jl short loc_7ade07
loc_7ade83:
push dword ptr [ebx + 098h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_7854e4
mov edi, eax
test edi, edi
jl near ptr loc_7ade07
mov eax, dword ptr [ebx + 098h]
mov edx, esi
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [eax + 010h]
shl edx, 2
mov ecx, edx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 8]
and ecx, 3
rep movsb
shl eax, 4
mov dword ptr [ebp - 014h], eax
lea esi, [ebp + eax*1 - 0FCh]
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [eax + 8]
mov ecx, edx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp - 4]
and ecx, 3
rep movsb
mov edi, dword ptr [eax + 8]
mov ecx, edx
mov eax, ecx
shr ecx, 2
add edi, edx
lea esi, [ebp - 0ECh]
sub esi, dword ptr [ebp - 014h]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebp - 4]
mov ecx, dword ptr [edi + 8]
mov esi, dword ptr [ecx]
mov ecx, dword ptr [ecx + edx*1]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [edi + 010h]
mov ecx, dword ptr [ecx]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [esi]
mov dword ptr [ebp - 014h], edx
jne short loc_7adf3a
mov edx, dword ptr [eax + 8]
cmp edx, dword ptr [esi + 8]
je near ptr loc_7ade04
mov edx, dword ptr [ebp - 014h]
loc_7adf3a:
cmp ecx, dword ptr [edx]
jne short loc_7adf4a
mov eax, dword ptr [eax + 8]
cmp eax, dword ptr [edx + 8]
je near ptr loc_7ade04
loc_7adf4a:
mov eax, dword ptr [ebx]
xor esi, esi
push esi
push edi
mov ecx, ebx
call dword ptr [eax + 024h]
test eax, eax
jne near ptr loc_7ade04
cmp dword ptr [ebp - 038h], esi
jbe short loc_7adf71
loc_7adf62:
mov ecx, dword ptr [ebp + eax*4 - 013Ch]
inc eax
cmp eax, dword ptr [ebp - 038h]
mov dword ptr [ecx], esi
jb short loc_7adf62
loc_7adf71:
mov ecx, dword ptr [ebx + 018h]
lea esi, [ebx + 094h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_7adf8a
push 1
call near ptr sub_784bd1
loc_7adf8a:
mov eax, dword ptr [esi]
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [ecx + eax*4], edi
xor edi, edi
jmp near ptr loc_7ade15
loc_7adf99:
cmp dword ptr [ebp - 8], esi
jne short loc_7adfcf
loc_7adf9e:
push esi
mov esi, dword ptr [ebp - 020h]
push esi
lea eax, [esi + esi*1]
push eax
mov eax, esi
and eax, 0FFFFFFh
or eax, 020000000h
push eax
call near ptr sub_785202
mov edi, eax
test edi, edi
jl near ptr loc_7ade07
cmp dword ptr [ebp - 010h], 0
jne near ptr loc_7ade5b
jmp short loc_7adfd2
loc_7adfcf:
mov esi, dword ptr [ebp - 020h]
loc_7adfd2:
cmp dword ptr [ebp - 8], 1
je near ptr loc_7ade61
jmp near ptr loc_7ade83
.text ends
end

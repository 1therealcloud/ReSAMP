.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7930de
public loc_7930e6
public loc_79310d
public loc_793161
public loc_79316f
public loc_793198
public loc_7931b6
public loc_7931cc
public loc_7931dd
public loc_7931e8
public loc_7931ec
public loc_7931ef
.text segment byte public use32 'CODE'
sub_7930de:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
loc_7930e6:
test esi, esi
je near ptr loc_7931ec
mov eax, dword ptr [esi + 4]
cmp eax, 1
jne short loc_79310d
push dword ptr [esi + 8]
mov ecx, edi
call near ptr sub_7930de
test eax, eax
je near ptr loc_7931e8
mov esi, dword ptr [esi + 0Ch]
jmp short loc_7930e6
loc_79310d:
cmp eax, 0Dh
je short loc_793161
cmp eax, 0Ch
jne near ptr loc_7931ec
mov eax, dword ptr [esi + 01Ch]
cmp eax, 014h
jl near ptr loc_7931cc
cmp eax, 015h
jle near ptr loc_7931e8
cmp eax, 019h
je near ptr loc_7931e8
cmp eax, 01Ah
je short loc_79316f
cmp eax, 01Bh
jne near ptr loc_7931cc
mov esi, dword ptr [esi + 024h]
test esi, esi
je near ptr loc_7931e8
cmp dword ptr [esi + 4], 0Ch
jne near ptr loc_7931e8
mov esi, dword ptr [esi + 024h]
jmp short loc_7930e6
loc_793161:
xor eax, eax
cmp dword ptr [esi + 010h], 6
setne al
jmp near ptr loc_7931ef
loc_79316f:
mov eax, dword ptr [esi + 020h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + 018h]
cmp eax, 046h
jg short loc_793198
cmp eax, 044h
jge short loc_7931e8
cmp eax, 9
je short loc_7931e8
cmp eax, 01Ah
je short loc_7931e8
cmp eax, 028h
je short loc_7931e8
cmp eax, 03Dh
je short loc_7931e8
jmp short loc_7931b6
loc_793198:
cmp eax, 048h
jl short loc_7931b6
cmp eax, 04Ah
jle short loc_7931e8
cmp eax, 04Bh
jle short loc_7931b6
cmp eax, 04Eh
jle short loc_7931e8
cmp eax, 04Fh
jle short loc_7931b6
cmp eax, 052h
jle short loc_7931e8
loc_7931b6:
mov esi, dword ptr [esi + 024h]
push dword ptr [esi + 8]
mov ecx, edi
call near ptr sub_7930de
test eax, eax
je short loc_7931e8
push dword ptr [esi + 0Ch]
jmp short loc_7931dd
loc_7931cc:
push dword ptr [esi + 020h]
mov ecx, edi
call near ptr sub_7930de
test eax, eax
je short loc_7931e8
push dword ptr [esi + 024h]
loc_7931dd:
mov ecx, edi
call near ptr sub_7930de
test eax, eax
jne short loc_7931ec
loc_7931e8:
xor eax, eax
jmp short loc_7931ef
loc_7931ec:
xor eax, eax
inc eax
loc_7931ef:
pop edi
pop esi
ret 4
.text ends
end

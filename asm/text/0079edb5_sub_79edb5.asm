.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotAccessWC:byte
extern aSSIsNotSupport:byte
extern sub_7899a1:near
extern unk_8dcfe0:byte
extern unk_8dcff0:byte
public sub_79edb5
public loc_79edd1
public loc_79ee28
public loc_79ee49
public loc_79ee56
public loc_79ee66
public loc_79ee92
public loc_79eea4
public loc_79eeb8
public loc_79eec7
public loc_79eec9
public loc_79eece
public loc_79eed5
public loc_79eed9
public loc_79eedd
public loc_79eee1
public loc_79eee5
public loc_79eee7
public loc_79eee8
public loc_79eeed
public loc_79eeef
public loc_79eef0
public loc_79eef2
public loc_79ef22
public loc_79ef38
.text segment byte public use32 'CODE'
sub_79edb5:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
xor edx, edx
cmp dword ptr [ecx + 0Ch], edx
push esi
push edi
jbe near ptr loc_79ee56
mov edi, dword ptr [ecx + 018h]
mov ebx, 04A000000h
loc_79edd1:
mov dword ptr [ecx + 094h], edx
mov esi, dword ptr [edi]
test esi, esi
mov dword ptr [ecx + 098h], esi
je short loc_79ee49
mov eax, dword ptr [esi]
test eax, eax
je short loc_79ee49
and eax, 0FF000000h
cmp eax, ebx
ja short loc_79ee28
je near ptr loc_79eedd
cmp eax, 042000000h
je near ptr loc_79eed9
cmp eax, 043000000h
je near ptr loc_79eed5
cmp eax, 046000000h
je near ptr loc_79eece
cmp eax, 047000000h
jne short loc_79ee49
xor eax, eax
inc eax
jmp near ptr loc_79eef0
loc_79ee28:
cmp eax, 04B000000h
je near ptr loc_79eeed
cmp eax, 04E000000h
je near ptr loc_79eee5
cmp eax, 04F000000h
je near ptr loc_79eee1
loc_79ee49:
inc edx
add edi, 4
cmp edx, dword ptr [ecx + 0Ch]
jb near ptr loc_79edd1
loc_79ee56:
and dword ptr [ebp - 4], 0
cmp dword ptr [ecx + 0Ch], 0
jbe short loc_79eec7
mov eax, dword ptr [ecx + 018h]
mov dword ptr [ebp - 0Ch], eax
loc_79ee66:
mov eax, dword ptr [ebp - 4]
mov dword ptr [ecx + 094h], eax
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax]
xor edx, edx
cmp eax, edx
mov dword ptr [ecx + 098h], eax
je short loc_79eeb8
cmp dword ptr [eax], edx
je short loc_79eeb8
cmp dword ptr [eax + 4], edx
mov dword ptr [ebp - 8], edx
jbe short loc_79eeb8
mov edi, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + 8]
loc_79ee92:
mov esi, dword ptr [edx]
mov esi, dword ptr [edi + esi*4]
mov ebx, dword ptr [ecx + 058h]
cmp dword ptr [esi], ebx
jne short loc_79eea4
cmp byte ptr [esi + 050h], 5
je short loc_79ef22
loc_79eea4:
inc dword ptr [ebp - 8]
mov esi, dword ptr [ecx + 098h]
mov ebx, dword ptr [ebp - 8]
add edx, 4
cmp ebx, dword ptr [esi + 4]
jb short loc_79ee92
loc_79eeb8:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 0Ch], 4
cmp eax, dword ptr [ecx + 0Ch]
jb short loc_79ee66
loc_79eec7:
xor eax, eax
loc_79eec9:
pop edi
pop esi
pop ebx
leave
ret
loc_79eece:
xor edx, edx
inc edx
mov eax, edx
jmp short loc_79eef2
loc_79eed5:
xor eax, eax
jmp short loc_79eef0
loc_79eed9:
xor eax, eax
jmp short loc_79eee8
loc_79eedd:
push 2
jmp short loc_79eee7
loc_79eee1:
push 3
jmp short loc_79eeef
loc_79eee5:
push 3
loc_79eee7:
pop eax
loc_79eee8:
xor edx, edx
inc edx
jmp short loc_79eef2
loc_79eeed:
push 2
loc_79eeef:
pop eax
loc_79eef0:
xor edx, edx
loc_79eef2:
mov edi, dword ptr [ecx + 030h]
and edi, 0FFh
push edi
push dword ptr [edx*4 + unk_8dcff0]
push dword ptr [eax*4 + unk_8dcfe0]
push offset aSSIsNotSupport
push 011B4h
push dword ptr [esi + 034h]
push ecx
call near ptr sub_7899a1
add esp, 01Ch
jmp short loc_79ef38
loc_79ef22:
push offset aCannotAccessWC
push 011A0h
push dword ptr [eax + 034h]
push ecx
call near ptr sub_7899a1
add esp, 010h
loc_79ef38:
mov eax, 080004005h
jmp short loc_79eec9
.text ends
end

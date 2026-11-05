.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aTexcoordInputs:byte
extern sub_789a10:near
public sub_79d329
public loc_79d353
public loc_79d380
public loc_79d38d
public loc_79d39a
public loc_79d39d
public loc_79d3b6
public loc_79d3c4
public loc_79d3dc
public loc_79d3fb
.text segment byte public use32 'CODE'
sub_79d329:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ecx + 088h]
cmp eax, dword ptr [ecx + 0138h]
push ebx
push esi
push edi
mov dword ptr [ebp - 0Ch], eax
jae near ptr loc_79d3fb
mov edx, dword ptr [ecx + 0144h]
lea eax, [edx + eax*4]
mov dword ptr [ebp - 8], eax
loc_79d353:
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax]
test esi, esi
je short loc_79d3c4
mov eax, dword ptr [esi]
test eax, eax
je short loc_79d3c4
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx]
mov edi, dword ptr [ecx + 014h]
mov edx, dword ptr [edi + edx*4]
mov edx, dword ptr [edx]
cmp edx, dword ptr [ecx + 05Ch]
jne short loc_79d380
and eax, 0FF000000h
cmp eax, 010000000h
je short loc_79d3c4
loc_79d380:
and dword ptr [ebp - 4], 0
cmp dword ptr [esi + 4], 0
jbe short loc_79d3c4
mov ebx, dword ptr [esi + 8]
loc_79d38d:
mov eax, dword ptr [ebx]
mov eax, dword ptr [edi + eax*4]
mov edx, dword ptr [eax + 020h]
mov dword ptr [ebp - 010h], edx
jmp short loc_79d39d
loc_79d39a:
mov eax, dword ptr [edi + edx*4]
loc_79d39d:
mov edx, dword ptr [eax + 024h]
cmp edx, -1
jne short loc_79d39a
cmp byte ptr [eax + 050h], 3
jne short loc_79d3b6
mov eax, dword ptr [eax + 020h]
or eax, dword ptr [ebp - 010h]
test ah, 2
je short loc_79d3dc
loc_79d3b6:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add ebx, 4
cmp eax, dword ptr [esi + 4]
jb short loc_79d38d
loc_79d3c4:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], 4
cmp eax, dword ptr [ecx + 0138h]
jb near ptr loc_79d353
jmp short loc_79d3fb
loc_79d3dc:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFh
push eax
push offset aTexcoordInputs
push 01263h
push dword ptr [esi + 034h]
push ecx
call near ptr sub_789a10
add esp, 014h
loc_79d3fb:
pop edi
pop esi
xor eax, eax
pop ebx
leave
ret
.text ends
end

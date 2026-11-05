.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7a1394:near
public sub_7a1774
public loc_7a1782
public loc_7a17aa
public loc_7a17d7
public loc_7a17e0
public loc_7a17e2
.text segment byte public use32 'CODE'
sub_7a1774:
push esi
push edi
mov esi, ecx
xor edi, edi
cmp dword ptr [esi + 088h], edi
jbe short loc_7a17e0
loc_7a1782:
mov eax, dword ptr [esi + 0144h]
mov ecx, dword ptr [eax + edi*4]
mov edx, dword ptr [ecx]
mov eax, edx
and edx, 0FF000000h
and eax, 0FFFFFFh
cmp edx, 044000000h
je short loc_7a17aa
cmp edx, 040000000h
jne short loc_7a17d7
loc_7a17aa:
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [esi + 060h]
jne short loc_7a17d7
push dword ptr [eax + 8]
mov ecx, esi
push dword ptr [esi + 0134h]
push dword ptr [esi + 0140h]
call near ptr sub_7a1394
test eax, eax
jl short loc_7a17e2
loc_7a17d7:
inc edi
cmp edi, dword ptr [esi + 088h]
jb short loc_7a1782
loc_7a17e0:
xor eax, eax
loc_7a17e2:
pop edi
pop esi
ret
.text ends
end

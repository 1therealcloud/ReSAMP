.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7a8ff5:near
extern sub_7aafef:near
extern sub_7adfe1:near
extern sub_7ae2d1:near
extern sub_7ae51f:near
extern sub_7b00be:near
extern sub_7b1253:near
extern sub_7b1277:near
extern sub_7b1da3:near
extern sub_7b1f01:near
extern sub_7b207b:near
extern sub_7b23a7:near
public sub_7ab5ea
public loc_7ab5f7
public loc_7ab61b
public loc_7ab621
public loc_7ab636
public loc_7ab67f
public loc_7ab688
public loc_7ab69b
public loc_7ab6a4
public loc_7ab6b9
public loc_7ab6c2
public loc_7ab6c9
public loc_7ab6d1
public loc_7ab6db
public loc_7ab6f0
public loc_7ab74c
public loc_7ab751
public loc_7ab758
public loc_7ab75c
public loc_7ab762
public loc_7ab764
.text segment byte public use32 'CODE'
sub_7ab5ea:
push ebx
push ebp
push esi
push edi
mov esi, ecx
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_7ab621
loc_7ab5f7:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov ecx, esi
mov dword ptr [esi + 098h], eax
call near ptr sub_7aafef
test eax, eax
jne short loc_7ab61b
mov ecx, esi
call near ptr sub_7b00be
loc_7ab61b:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7ab5f7
loc_7ab621:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
mov ebx, 0FF000000h
mov ebp, 0200h
jbe near ptr loc_7ab6db
loc_7ab636:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebx
cmp eax, 011000000h
je short loc_7ab6c2
cmp eax, 016000000h
je short loc_7ab6b9
cmp eax, 021000000h
je short loc_7ab6a4
cmp eax, 024000000h
je short loc_7ab688
cmp eax, 025000000h
je short loc_7ab67f
cmp eax, 030000000h
jne short loc_7ab6d1
mov ecx, esi
call near ptr sub_7a8ff5
jmp short loc_7ab6c9
loc_7ab67f:
mov ecx, esi
call near ptr sub_7b23a7
jmp short loc_7ab6c9
loc_7ab688:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, ebp
jb short loc_7ab69b
mov ecx, esi
call near ptr sub_7b207b
loc_7ab69b:
mov ecx, esi
call near ptr sub_7b1277
jmp short loc_7ab6c9
loc_7ab6a4:
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, ebp
jb short loc_7ab6d1
mov ecx, esi
call near ptr sub_7ae51f
jmp short loc_7ab6c9
loc_7ab6b9:
mov ecx, esi
call near ptr sub_7b1da3
jmp short loc_7ab6c9
loc_7ab6c2:
mov ecx, esi
call near ptr sub_7b1253
loc_7ab6c9:
test eax, eax
jl near ptr loc_7ab764
loc_7ab6d1:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb near ptr loc_7ab636
loc_7ab6db:
mov ecx, esi
call near ptr sub_7b00be
mov ecx, esi
call near ptr sub_7ae2d1
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_7ab762
loc_7ab6f0:
mov eax, dword ptr [esi + 018h]
mov dword ptr [esi + 094h], edi
mov eax, dword ptr [eax + edi*4]
mov dword ptr [esi + 098h], eax
mov eax, dword ptr [eax]
and eax, ebx
cmp eax, 012000000h
je short loc_7ab751
cmp eax, 014000000h
je short loc_7ab751
cmp eax, 015000000h
je short loc_7ab751
cmp eax, 030000000h
je short loc_7ab751
cmp eax, 0F3000000h
je short loc_7ab751
cmp eax, 0F4000000h
je short loc_7ab751
cmp eax, 0F5000000h
jne short loc_7ab75c
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, ebp
jb short loc_7ab74c
mov ecx, esi
call near ptr sub_7b1f01
jmp short loc_7ab758
loc_7ab74c:
xor eax, eax
inc eax
jmp short loc_7ab758
loc_7ab751:
mov ecx, esi
call near ptr sub_7adfe1
loc_7ab758:
test eax, eax
jl short loc_7ab764
loc_7ab75c:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_7ab6f0
loc_7ab762:
xor eax, eax
loc_7ab764:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end

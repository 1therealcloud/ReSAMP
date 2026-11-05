.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ad16b
public loc_7ad1bd
public loc_7ad1c3
public loc_7ad1ea
public loc_7ad1ed
public loc_7ad1f9
public loc_7ad208
public loc_7ad223
public loc_7ad24a
public loc_7ad253
public loc_7ad25e
public loc_7ad269
public loc_7ad279
public loc_7ad27e
public loc_7ad284
public loc_7ad28c
public loc_7ad298
public loc_7ad2a3
public loc_7ad2b3
public loc_7ad2c5
public loc_7ad2cf
public loc_7ad2d5
public loc_7ad2d7
.text segment byte public use32 'CODE'
sub_7ad16b:
push ebp
mov ebp, esp
sub esp, 034h
push ebx
xor eax, eax
push esi
push edi
lea edi, [ebp - 024h]
stosd
stosd
stosd
mov ebx, ecx
mov ecx, dword ptr [ebp + 8]
stosd
mov eax, dword ptr [ecx]
mov edx, eax
and edx, 0FF000000h
cmp edx, 030000000h
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 014h], eax
je near ptr loc_7ad28c
cmp edx, 0FA000000h
je near ptr loc_7ad28c
xor edx, edx
cmp dword ptr [ebp + 010h], edx
mov dword ptr [ebp - 4], edx
jbe near ptr loc_7ad24a
mov eax, dword ptr [ecx + 0Ch]
jmp short loc_7ad1c3
loc_7ad1bd:
mov ebx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp + 8]
loc_7ad1c3:
cmp eax, edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_7ad279
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp - 4]
mov esi, dword ptr [eax + edx*4]
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + 010h]
mov ebx, dword ptr [eax + esi*4]
lea edi, [ebp - 024h]
sub edi, edx
jmp short loc_7ad1ed
loc_7ad1ea:
mov ecx, dword ptr [ebp + 8]
loc_7ad1ed:
cmp esi, dword ptr [edx]
jne short loc_7ad1f9
mov eax, dword ptr [ebp + 01Ch]
cmp dword ptr [ebx + 020h], eax
je short loc_7ad208
loc_7ad1f9:
mov eax, dword ptr [edx]
cmp dword ptr [ebx + 024h], eax
jne short loc_7ad223
mov eax, dword ptr [ebp + 01Ch]
cmp dword ptr [ebx + 020h], eax
jne short loc_7ad223
loc_7ad208:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp + eax*4 - 034h], ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [edi + edx*1], 1
loc_7ad223:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ecx + 0Ch]
add edx, 4
cmp dword ptr [ebp - 8], eax
jb short loc_7ad1ea
xor edx, edx
cmp dword ptr [ebp - 0Ch], edx
je short loc_7ad279
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp + 010h]
jb near ptr loc_7ad1bd
mov eax, dword ptr [ebp - 014h]
loc_7ad24a:
xor ecx, ecx
and eax, 0FFFFFFh
jbe short loc_7ad25e
loc_7ad253:
cmp dword ptr [ebp + ecx*4 - 024h], edx
je short loc_7ad279
inc ecx
cmp ecx, eax
jb short loc_7ad253
loc_7ad25e:
mov eax, dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 014h]
push 4
sub ecx, eax
pop esi
loc_7ad269:
mov edx, dword ptr [ecx + eax*1]
cmp edx, 4
jae short loc_7ad27e
mov edx, dword ptr [ebp + edx*4 - 034h]
mov dword ptr [eax], edx
jmp short loc_7ad284
loc_7ad279:
xor eax, eax
inc eax
jmp short loc_7ad2d7
loc_7ad27e:
mov dword ptr [eax], 0FFh
loc_7ad284:
add eax, 4
dec esi
jne short loc_7ad269
jmp short loc_7ad2d5
loc_7ad28c:
and eax, 0FFFFFFh
push 0
pop edi
mov edx, edi
jbe short loc_7ad2a3
loc_7ad298:
mov esi, dword ptr [ebp + 018h]
mov dword ptr [esi + edx*4], edx
inc edx
cmp edx, eax
jb short loc_7ad298
loc_7ad2a3:
cmp dword ptr [ebp + 010h], edi
jbe short loc_7ad2d5
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ebx + 014h]
mov esi, dword ptr [eax]
mov ebx, dword ptr [ebp + 01Ch]
loc_7ad2b3:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + edi*4]
cmp eax, esi
mov ecx, dword ptr [edx + eax*4]
jne short loc_7ad2c5
cmp dword ptr [ecx + 020h], ebx
je short loc_7ad2cf
loc_7ad2c5:
cmp dword ptr [ecx + 024h], esi
jne short loc_7ad279
cmp dword ptr [ecx + 020h], ebx
jne short loc_7ad279
loc_7ad2cf:
inc edi
cmp edi, dword ptr [ebp + 010h]
jb short loc_7ad2b3
loc_7ad2d5:
xor eax, eax
loc_7ad2d7:
pop edi
pop esi
pop ebx
leave
ret 018h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_788a0a:near
public sub_78fec7
public loc_78feeb
public loc_78ff07
public loc_78ff3c
public loc_78ff42
public loc_78ff66
public loc_78ff8b
public loc_78ff96
public loc_78ffca
public loc_78ffcf
public loc_78fff5
public loc_790006
public loc_790010
public loc_790015
public loc_79001c
public loc_790020
public loc_790027
public loc_79003d
public loc_790041
public loc_790043
public loc_790055
public loc_79005b
public loc_790060
public loc_790069
public loc_790070
public loc_790090
public loc_79009b
public loc_7900b9
public loc_7900d4
public loc_7900e6
public loc_79010b
public loc_79011d
public loc_790136
public loc_79013b
public loc_790143
public loc_790146
public loc_790158
public loc_790174
public loc_79017c
public loc_790191
public loc_7901ad
public loc_7901b8
public loc_7901c2
public loc_7901d7
public loc_7901dc
public loc_7901ec
public loc_7901f8
public loc_790201
public loc_790216
public loc_790218
public loc_790232
public loc_790243
public loc_79024d
public loc_79025d
public loc_790279
public loc_790299
public loc_7902aa
public loc_7902c9
public loc_7902cf
public loc_7902d1
.text segment byte public use32 'CODE'
sub_78fec7:
push ebp
mov ebp, esp
sub esp, 02Ch
and dword ptr [ebp - 0Ch], 0
push ebx
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
mov edi, dword ptr [ebp + 010h]
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 8], 1
mov dword ptr [ebp - 018h], 4
loc_78feeb:
cmp dword ptr [esi], -1
je short loc_78ff42
cmp dword ptr [ebp - 8], 4
jae short loc_78ff42
mov eax, edi
sub eax, dword ptr [ebp + 0Ch]
push 4
pop edx
sub edx, dword ptr [ebp - 8]
lea ecx, [esi + 4]
mov dword ptr [ebp - 01Ch], eax
loc_78ff07:
mov ebx, dword ptr [ecx]
cmp ebx, -1
je short loc_78ff3c
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov edi, dword ptr [esi]
mov edi, dword ptr [eax + edi*4]
mov eax, dword ptr [eax + ebx*4]
fld qword ptr [edi + 010h]
fcomp qword ptr [eax + 010h]
mov edi, dword ptr [ebp + 010h]
fnstsw ax
test ah, 044h
jp short loc_78ff3c
or dword ptr [ecx], 0FFFFFFFFh
mov eax, dword ptr [ebp - 0Ch]
mov ebx, dword ptr [ebp - 01Ch]
mov ebx, dword ptr [ebx + ecx*1]
add eax, edi
or dword ptr [eax], ebx
loc_78ff3c:
add ecx, 4
dec edx
jne short loc_78ff07
loc_78ff42:
inc dword ptr [ebp - 8]
add dword ptr [ebp - 0Ch], 4
add esi, 4
dec dword ptr [ebp - 018h]
jne short loc_78feeb
mov ebx, dword ptr [ebp + 0Ch]
xor esi, esi
mov dword ptr [ebp - 8], ebx
sub dword ptr [ebp - 8], edi
mov dword ptr [ebp + 010h], esi
mov dword ptr [ebp - 0Ch], esi
mov eax, edi
mov ecx, edi
loc_78ff66:
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx + eax*1]
cmp edx, -1
je short loc_78ff96
mov ebx, dword ptr [ebp - 8]
mov dword ptr [ebx + ecx*1], edx
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [ebp - 4]
test byte ptr [edx + 090h], 6
je short loc_78ff8b
test dword ptr [eax], esi
jne short loc_790006
loc_78ff8b:
or esi, dword ptr [eax]
inc dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 0Ch]
add ecx, 4
loc_78ff96:
inc dword ptr [ebp - 0Ch]
add eax, 4
cmp dword ptr [ebp - 0Ch], 4
jb short loc_78ff66
xor edx, edx
cmp dword ptr [ebp + 010h], edx
je near ptr loc_7902cf
cmp dword ptr [ebp + 010h], 1
jne near ptr loc_790070
mov eax, dword ptr [ebp - 4]
test byte ptr [eax + 090h], 4
jne near ptr loc_790070
mov esi, dword ptr [ebp + 8]
loc_78ffca:
xor edx, edx
mov dword ptr [ebp + 0Ch], edx
loc_78ffcf:
mov ecx, dword ptr [esi + edx*4]
cmp ecx, -1
je short loc_78fff5
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebx]
fld qword ptr [ecx + 010h]
mov eax, dword ptr [eax + edi*4]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_790010
inc dword ptr [ebp + 0Ch]
loc_78fff5:
inc edx
cmp edx, 4
jb short loc_78ffcf
cmp dword ptr [ebp + 0Ch], 0
je short loc_790015
add esi, 010h
jmp short loc_78ffca
loc_790006:
mov eax, 080004005h
jmp near ptr loc_7902d1
loc_790010:
mov eax, dword ptr [esi + edx*4]
jmp short loc_790069
loc_790015:
mov edi, dword ptr [ebp + 8]
xor esi, esi
mov ecx, edi
loc_79001c:
xor edx, edx
xor eax, eax
loc_790020:
cmp dword ptr [ecx + eax*4], -1
je short loc_790027
inc edx
loc_790027:
inc eax
cmp eax, 4
jb short loc_790020
test edx, edx
je short loc_79003d
cmp dword ptr [ecx + 0Ch], -1
je short loc_79005b
inc esi
add ecx, 010h
jmp short loc_79001c
loc_79003d:
xor edx, edx
mov ecx, edi
loc_790041:
xor eax, eax
loc_790043:
cmp dword ptr [ecx + eax*4], -1
je short loc_790055
inc eax
cmp eax, 4
jb short loc_790043
inc edx
add ecx, 010h
jmp short loc_790041
loc_790055:
push dword ptr [ebx]
push eax
push edx
jmp short loc_790060
loc_79005b:
push dword ptr [ebx]
push 3
push esi
loc_790060:
mov ecx, dword ptr [ebp - 4]
push edi
call near ptr sub_788a0a
loc_790069:
mov dword ptr [ebx], eax
jmp near ptr loc_7902cf
loc_790070:
mov eax, dword ptr [ebp - 4]
test byte ptr [eax + 090h], 6
jne near ptr loc_7901b8
mov eax, dword ptr [ebp + 8]
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
mov dword ptr [ebp + 0Ch], edx
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 018h], eax
loc_790090:
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 8], edx
xor edi, edi
loc_79009b:
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + edi*4]
cmp eax, -1
je short loc_7900e6
inc dword ptr [ebp - 010h]
xor ecx, ecx
cmp dword ptr [ebp + 010h], ecx
jbe short loc_7900e6
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + 014h]
mov esi, dword ptr [edx + eax*4]
loc_7900b9:
mov eax, dword ptr [ebx + ecx*4]
fld qword ptr [esi + 010h]
mov eax, dword ptr [edx + eax*4]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_7900d4
inc ecx
cmp ecx, dword ptr [ebp + 010h]
jb short loc_7900b9
jmp short loc_7900e6
loc_7900d4:
xor eax, eax
inc eax
shl eax, cl
mov ecx, dword ptr [ebp - 0Ch]
db 085h,0C1h ; test ecx, eax
jne short loc_7900e6
or dword ptr [ebp - 0Ch], eax
inc dword ptr [ebp - 8]
loc_7900e6:
inc edi
cmp edi, 4
jb short loc_79009b
mov eax, dword ptr [ebp + 010h]
sub eax, dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 010h]
lea edx, [ecx + eax*1]
cmp edx, 4
ja short loc_79010b
cmp eax, dword ptr [ebp - 01Ch]
jae short loc_79010b
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 014h]
mov dword ptr [ebp + 0Ch], eax
loc_79010b:
xor edx, edx
cmp ecx, edx
je short loc_79011d
inc dword ptr [ebp - 014h]
add dword ptr [ebp - 018h], 010h
jmp near ptr loc_790090
loc_79011d:
xor esi, esi
cmp dword ptr [ebp + 010h], edx
jbe near ptr loc_7902cf
mov eax, dword ptr [ebp + 0Ch]
shl eax, 4
add eax, dword ptr [ebp + 8]
mov dword ptr [ebp - 01Ch], eax
jmp short loc_79013b
loc_790136:
mov eax, dword ptr [ebp - 01Ch]
xor edx, edx
loc_79013b:
or dword ptr [ebp - 018h], 0FFFFFFFFh
xor edi, edi
jmp short loc_790146
loc_790143:
mov eax, dword ptr [ebp - 01Ch]
loc_790146:
mov ecx, dword ptr [eax + edi*4]
cmp ecx, -1
jne short loc_790158
cmp dword ptr [ebp - 018h], ecx
jne short loc_790174
mov dword ptr [ebp - 018h], edi
jmp short loc_790174
loc_790158:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx + esi*4]
fld qword ptr [ecx + 010h]
mov eax, dword ptr [eax + edx*4]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_79017c
loc_790174:
inc edi
cmp edi, 4
jb short loc_790143
jmp short loc_790191
loc_79017c:
push dword ptr [ebx + esi*4]
mov ecx, dword ptr [ebp - 4]
push edi
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_788a0a
mov dword ptr [ebx + esi*4], eax
loc_790191:
cmp edi, 4
jne short loc_7901ad
push dword ptr [ebx + esi*4]
mov ecx, dword ptr [ebp - 4]
push dword ptr [ebp - 018h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_788a0a
mov dword ptr [ebx + esi*4], eax
loc_7901ad:
inc esi
cmp esi, dword ptr [ebp + 010h]
jb short loc_790136
jmp near ptr loc_7902cf
loc_7901b8:
lea ecx, [ebp - 02Ch]
push 4
mov eax, ebx
sub ecx, ebx
pop edx
loc_7901c2:
mov esi, dword ptr [eax]
or dword ptr [eax], 0FFFFFFFFh
mov dword ptr [ecx + eax*1], esi
add eax, 4
dec edx
jne short loc_7901c2
xor eax, eax
cmp dword ptr [ebp + 010h], eax
jbe short loc_7901f8
loc_7901d7:
xor ecx, ecx
lea edx, [edi + eax*4]
loc_7901dc:
xor esi, esi
inc esi
shl esi, cl
test dword ptr [edx], esi
je short loc_7901ec
mov esi, dword ptr [ebp + eax*4 - 02Ch]
mov dword ptr [ebx + ecx*4], esi
loc_7901ec:
inc ecx
cmp ecx, 4
jb short loc_7901dc
inc eax
cmp eax, dword ptr [ebp + 010h]
jb short loc_7901d7
loc_7901f8:
xor edx, edx
mov dword ptr [ebp + 010h], edx
xor ecx, ecx
mov eax, edi
loc_790201:
mov esi, dword ptr [ebp - 8]
cmp dword ptr [eax + esi*1], -1
je short loc_790216
xor esi, esi
inc esi
shl esi, cl
inc dword ptr [ebp + 010h]
mov dword ptr [eax], esi
jmp short loc_790218
loc_790216:
mov dword ptr [eax], edx
loc_790218:
inc ecx
add eax, 4
cmp ecx, 4
jb short loc_790201
mov eax, dword ptr [ebp + 8]
or dword ptr [ebp - 0Ch], 0FFFFFFFFh
mov ecx, ebx
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 010h], edx
sub ecx, eax
loc_790232:
xor ebx, ebx
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 018h], ebx
mov edi, eax
mov dword ptr [ebp - 01Ch], 4
loc_790243:
mov esi, dword ptr [edi]
cmp esi, -1
je short loc_79024d
inc dword ptr [ebp - 014h]
loc_79024d:
mov edx, dword ptr [ecx + edi*1]
cmp edx, -1
je short loc_790279
cmp esi, -1
jne short loc_79025d
inc ebx
jmp short loc_790279
loc_79025d:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + edx*4]
fld qword ptr [esi + 010h]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_790279
inc dword ptr [ebp - 018h]
loc_790279:
add edi, 4
dec dword ptr [ebp - 01Ch]
jne short loc_790243
mov eax, dword ptr [ebp - 018h]
add eax, ebx
cmp eax, dword ptr [ebp + 010h]
jne short loc_790299
cmp ebx, dword ptr [ebp - 0Ch]
jae short loc_790299
mov eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 8], eax
loc_790299:
xor esi, esi
cmp dword ptr [ebp - 014h], esi
je short loc_7902aa
inc dword ptr [ebp - 010h]
sub ecx, 010h
mov eax, edi
jmp short loc_790232
loc_7902aa:
mov eax, dword ptr [ebp + 0Ch]
lea edi, [eax + esi*4]
mov eax, dword ptr [edi]
cmp eax, -1
je short loc_7902c9
mov ecx, dword ptr [ebp - 4]
push eax
push esi
push dword ptr [ebp - 8]
push dword ptr [ebp + 8]
call near ptr sub_788a0a
mov dword ptr [edi], eax
loc_7902c9:
inc esi
cmp esi, 4
jb short loc_7902aa
loc_7902cf:
xor eax, eax
loc_7902d1:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end

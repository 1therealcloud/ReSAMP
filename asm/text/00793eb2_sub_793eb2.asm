.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_782811:near
extern sub_782878:near
extern sub_79279c:near
extern sub_79280e:near
extern sub_792897:near
extern sub_792c08:near
public sub_793eb2
public loc_793eca
public loc_793ecf
public loc_793ed4
public loc_793ed6
public loc_793edb
public loc_793ee6
public loc_793f05
public loc_793f38
public loc_793f45
public loc_793f7c
public loc_793fa2
public loc_793fa4
public loc_793fbd
public loc_793fec
public loc_793ffc
public loc_79400f
public loc_79402f
public loc_79403f
public loc_79405a
public loc_79406b
public loc_79407c
public loc_79408a
public loc_7940d7
public loc_794107
public loc_79410a
public loc_794112
public loc_79412a
public loc_794131
public loc_79413b
public loc_794180
public loc_79418f
public loc_7941d8
.text segment byte public use32 'CODE'
sub_793eb2:
push ebp
mov ebp, esp
sub esp, 04Ch
xor eax, eax
cmp dword ptr [ebp + 010h], eax
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 4], ecx
je short loc_793edb
cmp esi, eax
jne short loc_793ecf
loc_793eca:
xor eax, eax
inc eax
jmp short loc_793ed6
loc_793ecf:
cmp dword ptr [ebp + 0Ch], eax
jne short loc_793ee6
loc_793ed4:
xor eax, eax
loc_793ed6:
pop esi
leave
ret 0Ch
loc_793edb:
cmp esi, eax
jne short loc_793ecf
cmp dword ptr [ebp + 0Ch], eax
jne short loc_793ed4
jmp short loc_793eca
loc_793ee6:
push ebx
push edi
lea ecx, [ebp - 04Ch]
call near ptr sub_782811
lea ecx, [ebp - 028h]
call near ptr sub_782811
cmp dword ptr [esi + 4], 8
push 4
pop ebx
jne short loc_793f05
mov edi, esi
jmp short loc_793f38
loc_793f05:
mov ecx, dword ptr [ebp - 4]
push esi
lea edi, [ebp - 04Ch]
mov dword ptr [ebp - 03Ch], ebx
mov dword ptr [ebp - 034h], 1
call near ptr sub_79280e
cmp dword ptr [ebp + 010h], 0
mov dword ptr [ebp - 030h], eax
je short loc_793f38
mov ecx, dword ptr [ebp - 4]
push esi
call near ptr sub_79279c
test eax, eax
je short loc_793f38
mov dword ptr [ebp - 03Ch], 1
loc_793f38:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [eax + 4], 8
jne short loc_793f45
mov esi, eax
jmp short loc_793f7c
loc_793f45:
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
lea esi, [ebp - 028h]
mov dword ptr [ebp - 018h], ebx
mov dword ptr [ebp - 010h], 1
call near ptr sub_79280e
cmp dword ptr [ebp + 010h], 0
mov dword ptr [ebp - 0Ch], eax
je short loc_793f7c
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_79279c
test eax, eax
je short loc_793f7c
mov dword ptr [ebp - 018h], 1
loc_793f7c:
mov ecx, dword ptr [edi + 010h]
cmp ecx, ebx
je near ptr loc_794112
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
je near ptr loc_794112
test ecx, ecx
jne short loc_793fbd
cmp eax, 3
je near ptr loc_79412a
xor edx, edx
inc edx
loc_793fa2:
mov esi, edx
loc_793fa4:
lea ecx, [ebp - 028h]
call near ptr sub_782878
lea ecx, [ebp - 04Ch]
call near ptr sub_782878
pop edi
mov eax, esi
pop ebx
jmp near ptr loc_793ed6
loc_793fbd:
xor edx, edx
inc edx
cmp ecx, edx
jne short loc_79400f
test eax, eax
je short loc_793fa2
cmp eax, edx
je near ptr loc_79406b
cmp eax, 2
jne near ptr loc_79407c
mov eax, dword ptr [esi + 018h]
cmp eax, edx
jne short loc_793fec
mov ecx, dword ptr [edi + 01Ch]
cmp ecx, dword ptr [esi + 01Ch]
ja near ptr loc_79412a
loc_793fec:
mov esi, dword ptr [esi + 01Ch]
cmp esi, edx
jne short loc_793ffc
cmp dword ptr [edi + 01Ch], eax
ja near ptr loc_79412a
loc_793ffc:
cmp eax, edx
je short loc_793fa2
cmp esi, edx
je short loc_793fa2
imul eax, esi
cmp eax, dword ptr [edi + 01Ch]
jmp near ptr loc_79410a
loc_79400f:
cmp ecx, 2
jne short loc_79408a
test eax, eax
je short loc_793fa2
cmp eax, edx
jne short loc_79405a
mov eax, dword ptr [edi + 018h]
cmp eax, edx
jne short loc_79402f
mov ecx, dword ptr [edi + 01Ch]
cmp ecx, dword ptr [esi + 01Ch]
ja near ptr loc_79412a
loc_79402f:
mov edi, dword ptr [edi + 01Ch]
cmp edi, edx
jne short loc_79403f
cmp eax, dword ptr [esi + 01Ch]
ja near ptr loc_79412a
loc_79403f:
cmp eax, edx
je near ptr loc_793fa2
cmp edi, edx
je near ptr loc_793fa2
imul eax, edi
cmp eax, dword ptr [esi + 01Ch]
jmp near ptr loc_79410a
loc_79405a:
cmp eax, 2
jne short loc_79407c
mov eax, dword ptr [edi + 018h]
cmp eax, dword ptr [esi + 018h]
ja near ptr loc_79412a
loc_79406b:
mov eax, dword ptr [edi + 01Ch]
cmp eax, dword ptr [esi + 01Ch]
jbe near ptr loc_793fa2
jmp near ptr loc_79412a
loc_79407c:
cmp eax, 3
jne near ptr loc_793fa2
jmp near ptr loc_79412a
loc_79408a:
cmp ecx, 3
jne near ptr loc_793fa2
cmp eax, ecx
jne near ptr loc_79412a
mov esi, dword ptr [esi + 014h]
cmp esi, 0Dh
je near ptr loc_793fa2
cmp esi, 0Fh
jne short loc_7940d7
mov edi, dword ptr [edi + 014h]
cmp edi, esi
je near ptr loc_793fa2
cmp edi, 010h
je near ptr loc_793fa2
cmp edi, 011h
je near ptr loc_793fa2
cmp edi, 012h
je near ptr loc_793fa2
cmp edi, 013h
jmp short loc_79410a
loc_7940d7:
cmp esi, 014h
jne short loc_794107
mov edi, dword ptr [edi + 014h]
cmp edi, esi
je near ptr loc_793fa2
cmp edi, 015h
je near ptr loc_793fa2
cmp edi, 016h
je near ptr loc_793fa2
cmp edi, 017h
je near ptr loc_793fa2
cmp edi, 018h
jmp short loc_79410a
loc_794107:
cmp dword ptr [edi + 014h], esi
loc_79410a:
je near ptr loc_793fa2
jmp short loc_79412a
loc_794112:
mov ebx, dword ptr [edi + 01Ch]
mov eax, dword ptr [esi + 01Ch]
imul ebx, dword ptr [edi + 018h]
imul eax, dword ptr [esi + 018h]
cmp dword ptr [ebp + 010h], 0
je short loc_794180
cmp ebx, eax
jbe short loc_794131
loc_79412a:
xor esi, esi
jmp near ptr loc_793fa4
loc_794131:
xor esi, esi
test ebx, ebx
jbe near ptr loc_7941d8
loc_79413b:
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 04Ch]
push eax
push esi
push dword ptr [ebp + 8]
call near ptr sub_792c08
test eax, eax
jl short loc_79412a
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 028h]
push eax
push esi
push dword ptr [ebp + 0Ch]
call near ptr sub_792c08
test eax, eax
jl short loc_79412a
mov ecx, dword ptr [ebp - 4]
push 1
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 04Ch]
push eax
call near ptr sub_793eb2
test eax, eax
je short loc_79412a
inc esi
cmp esi, ebx
jb short loc_79413b
jmp short loc_7941d8
loc_794180:
cmp ecx, dword ptr [esi + 010h]
jne short loc_79412a
cmp ebx, eax
jne short loc_79412a
xor esi, esi
test ebx, ebx
jbe short loc_7941d8
loc_79418f:
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 04Ch]
push eax
push esi
push dword ptr [ebp + 8]
call near ptr sub_792c08
test eax, eax
jl short loc_79412a
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 028h]
push eax
push esi
push dword ptr [ebp + 0Ch]
call near ptr sub_792c08
test eax, eax
jl near ptr loc_79412a
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 028h]
push eax
lea eax, [ebp - 04Ch]
push eax
call near ptr sub_792897
test eax, eax
je near ptr loc_79412a
inc esi
cmp esi, ebx
jb short loc_79418f
loc_7941d8:
xor esi, esi
inc esi
jmp near ptr loc_793fa4
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern sub_8266f0:near
extern unk_8e36c0:byte
public __Gettnames
public loc_82ee3d
public loc_82ee78
public loc_82ef2e
public loc_82ef8a
public loc_82ef8d
public loc_82f055
.text segment byte public use32 'CODE'
__Gettnames:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
mov esi, dword ptr ds:[unk_8e36c0]
push edi
xor edi, edi
mov dword ptr [ebp - 4], edi
loc_82ee3d:
mov ebx, dword ptr [ebp - 4]
shl ebx, 2
push dword ptr [ebx + esi*1 + 01Ch]
call near ptr _strlen
push dword ptr [ebx + esi*1]
mov dword ptr [ebp - 010h], eax
call near ptr _strlen
add eax, edi
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], 7
pop ecx
pop ecx
mov ecx, dword ptr [ebp - 010h]
lea edi, [eax + ecx*1 + 2]
jb short loc_82ee3d
lea eax, [esi + 038h]
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 8], 0Ch
loc_82ee78:
mov ebx, dword ptr [ebp - 0Ch]
push dword ptr [ebx + 030h]
call near ptr _strlen
push dword ptr [ebx]
mov dword ptr [ebp - 010h], eax
call near ptr _strlen
add dword ptr [ebp - 0Ch], 4
pop ecx
pop ecx
mov ecx, dword ptr [ebp - 010h]
add eax, edi
dec dword ptr [ebp - 8]
lea edi, [eax + ecx*1 + 2]
jne short loc_82ee78
push dword ptr [esi + 098h]
call near ptr _strlen
push dword ptr [esi + 09Ch]
mov ebx, eax
call near ptr _strlen
push dword ptr [esi + 0A0h]
add eax, edi
lea edi, [eax + ebx*1 + 2]
call near ptr _strlen
push dword ptr [esi + 0A4h]
lea edi, [edi + eax*1 + 1]
call near ptr _strlen
push dword ptr [esi + 0A8h]
lea edi, [edi + eax*1 + 1]
call near ptr _strlen
lea eax, [edi + eax*1 + 1]
add eax, 0B8h
push eax
call near ptr _malloc
mov ebx, eax
add esp, 018h
test ebx, ebx
je near ptr loc_82f055
push 0B8h
push dword ptr ds:[unk_8e36c0]
lea edi, [ebx + 0B8h]
push ebx
call near ptr sub_8266f0
and dword ptr [ebp - 4], 0
lea eax, [esi + 01Ch]
mov dword ptr [ebp - 0Ch], ebx
add esp, 0Ch
sub dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 8], eax
loc_82ef2e:
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebx + eax*4], edi
mov eax, dword ptr [ebp - 8]
push dword ptr [eax - 01Ch]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
mov ecx, dword ptr [ebp - 0Ch]
lea edi, [edi + eax*1 + 1]
mov eax, dword ptr [ebp - 8]
mov dword ptr [ecx + eax*1], edi
push dword ptr [eax]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add dword ptr [ebp - 8], 4
add esp, 018h
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], 7
lea edi, [edi + eax*1 + 1]
jb short loc_82ef2e
lea eax, [ebx + 068h]
mov dword ptr [ebp - 4], eax
lea eax, [esi + 038h]
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 010h], 0Ch
jmp short loc_82ef8d
loc_82ef8a:
mov eax, dword ptr [ebp - 8]
loc_82ef8d:
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [eax + ecx*1], edi
push dword ptr [eax]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
lea edi, [edi + eax*1 + 1]
mov eax, dword ptr [ebp - 4]
mov dword ptr [eax], edi
mov eax, dword ptr [ebp - 8]
push dword ptr [eax + 030h]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
add dword ptr [ebp - 8], 4
add dword ptr [ebp - 4], 4
add esp, 018h
dec dword ptr [ebp - 010h]
lea edi, [edi + eax*1 + 1]
jne short loc_82ef8a
mov dword ptr [ebx + 098h], edi
push dword ptr [esi + 098h]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
lea edi, [edi + eax*1 + 1]
mov dword ptr [ebx + 09Ch], edi
push dword ptr [esi + 09Ch]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
lea edi, [edi + eax*1 + 1]
mov dword ptr [ebx + 0A0h], edi
push dword ptr [esi + 0A0h]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
lea edi, [edi + eax*1 + 1]
mov dword ptr [ebx + 0A4h], edi
push dword ptr [esi + 0A4h]
push edi
call near ptr _strcpy_0
push eax
call near ptr _strlen
lea eax, [edi + eax*1 + 1]
mov dword ptr [ebx + 0A8h], eax
push dword ptr [esi + 0A8h]
push eax
call near ptr _strcpy_0
add esp, 038h
loc_82f055:
pop edi
pop esi
mov eax, ebx
pop ebx
leave
ret
.text ends
end

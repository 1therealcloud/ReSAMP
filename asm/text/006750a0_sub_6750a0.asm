.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern sub_594970:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_870214:byte
public sub_6750a0
public loc_6750cf
public loc_6750df
public loc_675138
public loc_675147
public loc_67514f
public loc_67515c
public loc_675160
public loc_67518d
public loc_6751e0
public loc_675216
.text segment byte public use32 'CODE'
sub_6750a0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0598h]
sub esp, 8
cmp eax, 7
push ebx
push ebp
push esi
push edi
mov esi, ecx
jl short loc_6750cf
cmp eax, 010h
jg short loc_6750cf
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 010h], 064h
jmp short loc_6750df
loc_6750cf:
mov dword ptr [esp + 01Ch], 05Ah
mov dword ptr [esp + 010h], 0Ah
loc_6750df:
lea edi, [esi + 014h]
mov dword ptr [edi], 0
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov ebx, eax
cmp ebx, dword ptr [esp + 01Ch]
jge short loc_67515c
call near ptr _rand
cmp eax, 03FFFh
mov ecx, dword ptr [esi + 0Ch]
lea ebp, [esi + 010h]
push ebp
push edi
jge short loc_675138
push 3
call near ptr sub_594970
test al, al
jne short loc_67514f
push ebp
push edi
push 4
jmp short loc_675147
loc_675138:
push 4
call near ptr sub_594970
test al, al
jne short loc_67514f
push ebp
push edi
push 3
loc_675147:
mov ecx, dword ptr [esi + 0Ch]
call near ptr sub_594970
loc_67514f:
mov ebp, dword ptr [esp + 020h]
mov dword ptr [ebp], 0FFFFFFFFh
jmp short loc_675160
loc_67515c:
mov ebp, dword ptr [esp + 020h]
loc_675160:
cmp dword ptr [edi], 0
jne near ptr loc_675216
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 010h]
add edx, ecx
cmp ebx, edx
jge short loc_67518d
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esi + 010h]
push eax
push edi
push 1
call near ptr sub_594970
mov dword ptr [ebp], 0FFFFFFFFh
loc_67518d:
cmp dword ptr [edi], 0
jne near ptr loc_675216
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
add ecx, edx
cmp ebx, ecx
jge short loc_6751e0
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esi + 010h]
push eax
push edi
push 5
call near ptr sub_594970
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_870214]
call near ptr __ftol2
mov ecx, 01388h
sub ecx, eax
mov dword ptr [ebp], ecx
loc_6751e0:
cmp dword ptr [edi], 0
jne short loc_675216
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esi + 010h]
push edx
push edi
push 1
call near ptr sub_594970
mov dword ptr [ebp], 0FFFFFFFFh
cmp dword ptr [edi], 0
jne short loc_675216
mov ecx, dword ptr [esi + 0Ch]
lea eax, [esi + 010h]
push eax
push edi
push 2
call near ptr sub_594970
mov dword ptr [ebp], 0FFFFFFFFh
loc_675216:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret 8
.text ends
end

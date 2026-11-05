.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _gmtime:near
extern sub_835932:near
extern sub_835976:near
extern unk_8e3ae8:byte
extern unk_8e3aec:byte
extern unk_8e3af0:byte
public _localtime
public loc_832708
public loc_83276e
public loc_8327a8
public loc_8327b3
public loc_8327c9
public loc_8327eb
public loc_83280c
public loc_832832
public loc_832838
public loc_83283a
public loc_83283d
.text segment byte public use32 'CODE'
_localtime:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi], 0
jge short loc_832708
xor eax, eax
jmp near ptr loc_83283a
loc_832708:
call near ptr sub_835932
mov eax, dword ptr [esi]
cmp eax, 03F480h
jle short loc_83276e
cmp eax, 07FFC0B7Fh
jge short loc_83276e
sub eax, dword ptr ds:[unk_8e3ae8]
mov dword ptr [ebp + 8], eax
lea eax, [ebp + 8]
push eax
call near ptr _gmtime
cmp dword ptr ds:[unk_8e3aec], 0
pop ecx
mov esi, eax
je near ptr loc_832838
push esi
call near ptr sub_835976
test eax, eax
pop ecx
je near ptr loc_832838
mov eax, dword ptr ds:[unk_8e3af0]
sub dword ptr [ebp + 8], eax
lea eax, [ebp + 8]
push eax
call near ptr _gmtime
mov esi, eax
pop ecx
mov dword ptr [esi + 020h], 1
jmp near ptr loc_832838
loc_83276e:
push esi
call near ptr _gmtime
cmp dword ptr ds:[unk_8e3aec], 0
pop ecx
mov esi, eax
je short loc_8327a8
push esi
call near ptr sub_835976
test eax, eax
pop ecx
je short loc_8327a8
mov eax, dword ptr [esi]
sub eax, dword ptr ds:[unk_8e3af0]
sub eax, dword ptr ds:[unk_8e3ae8]
mov dword ptr [ebp + 8], eax
mov dword ptr [esi + 020h], 1
mov eax, dword ptr [ebp + 8]
jmp short loc_8327b3
loc_8327a8:
mov eax, dword ptr [esi]
sub eax, dword ptr ds:[unk_8e3ae8]
mov dword ptr [ebp + 8], eax
loc_8327b3:
push ebx
push 03Ch
pop ecx
cdq
mov ebx, ecx
idiv ebx
test edx, edx
mov dword ptr [esi], edx
jge short loc_8327c9
add edx, ecx
mov dword ptr [esi], edx
sub dword ptr [ebp + 8], ecx
loc_8327c9:
mov eax, dword ptr [ebp + 8]
cdq
mov ebx, ecx
idiv ebx
add eax, dword ptr [esi + 4]
mov dword ptr [ebp + 8], eax
cdq
idiv ebx
pop ebx
test edx, edx
mov dword ptr [esi + 4], edx
jge short loc_8327eb
add edx, 03Ch
mov dword ptr [esi + 4], edx
sub dword ptr [ebp + 8], ecx
loc_8327eb:
mov eax, dword ptr [ebp + 8]
cdq
idiv ecx
push 018h
pop ecx
add eax, dword ptr [esi + 8]
mov dword ptr [ebp + 8], eax
cdq
idiv ecx
test edx, edx
mov dword ptr [esi + 8], edx
jge short loc_83280c
add edx, ecx
mov dword ptr [esi + 8], edx
sub dword ptr [ebp + 8], ecx
loc_83280c:
mov eax, dword ptr [ebp + 8]
push 018h
cdq
pop ecx
idiv ecx
mov ecx, eax
test ecx, ecx
mov dword ptr [ebp + 8], ecx
jle short loc_83283d
mov eax, dword ptr [esi + 018h]
add eax, ecx
cdq
push 7
pop ecx
idiv ecx
mov dword ptr [esi + 018h], edx
mov eax, dword ptr [ebp + 8]
add dword ptr [esi + 0Ch], eax
loc_832832:
mov eax, dword ptr [ebp + 8]
add dword ptr [esi + 01Ch], eax
loc_832838:
mov eax, esi
loc_83283a:
pop esi
pop ebp
ret
loc_83283d:
jge short loc_832838
mov eax, dword ptr [esi + 018h]
lea eax, [eax + ecx*1 + 7]
cdq
push 7
pop ecx
idiv ecx
mov dword ptr [esi + 018h], edx
mov eax, dword ptr [ebp + 8]
add dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jg short loc_832832
add eax, 01Fh
dec dword ptr [esi + 014h]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 01Ch], 016Ch
mov dword ptr [esi + 010h], 0Bh
jmp short loc_832838
.text ends
end

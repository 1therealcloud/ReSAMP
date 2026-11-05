.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7858e9
public loc_785910
public loc_785924
public loc_785951
public loc_785971
public loc_785976
public loc_785985
public loc_78599f
public loc_7859c6
public loc_7859e9
public loc_7859f2
public loc_7859f9
.text segment byte public use32 'CODE'
sub_7858e9:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
mov ebx, dword ptr [ebp + 010h]
cmp ebx, 1
jbe near ptr loc_7859f9
shr ebx, 1
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
je near ptr loc_7859f2
lea eax, [ebx + ebx*1 + 1]
mov dword ptr [ebp - 4], eax
loc_785910:
mov edi, dword ptr [ebp - 4]
dec ebx
mov eax, dword ptr [esi + ebx*4]
dec edi
dec edi
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp - 0Ch], eax
jmp short loc_785971
loc_785924:
mov ecx, dword ptr [esi + edi*4]
lea eax, [edi + 1]
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 010h], eax
jae short loc_785951
push dword ptr [ebp + 014h]
mov eax, dword ptr [esi + edi*4 + 4]
push ecx
push eax
mov dword ptr [ebp - 014h], eax
call dword ptr [ebp + 8]
test eax, eax
jle short loc_785951
mov eax, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 010h]
mov dword ptr [ebp - 8], eax
loc_785951:
push dword ptr [ebp + 014h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp - 8]
call dword ptr [ebp + 8]
test eax, eax
jle short loc_785976
mov eax, dword ptr [esi + edi*4]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 0Ch], edi
mov dword ptr [esi + ecx*4], eax
lea edi, [edi + edi*1 + 1]
loc_785971:
cmp edi, dword ptr [ebp + 010h]
jb short loc_785924
loc_785976:
test ebx, ebx
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [esi + ecx*4], eax
ja short loc_785910
jmp short loc_7859f2
loc_785985:
mov ecx, dword ptr [ebp + 010h]
and dword ptr [ebp + 0Ch], 0
lea eax, [esi + ecx*4]
mov edx, dword ptr [eax]
xor edi, edi
mov dword ptr [ebp - 0Ch], edx
mov edx, dword ptr [esi]
inc edi
cmp ecx, edi
mov dword ptr [eax], edx
jbe short loc_7859e9
loc_78599f:
mov ebx, dword ptr [esi + edi*4]
lea eax, [edi + 1]
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 014h], eax
jae short loc_7859c6
push dword ptr [ebp + 014h]
mov eax, dword ptr [esi + edi*4 + 4]
push ebx
push eax
mov dword ptr [ebp - 010h], eax
call dword ptr [ebp + 8]
test eax, eax
jle short loc_7859c6
mov edi, dword ptr [ebp - 014h]
mov ebx, dword ptr [ebp - 010h]
loc_7859c6:
push dword ptr [ebp + 014h]
push dword ptr [ebp - 0Ch]
push ebx
call dword ptr [ebp + 8]
test eax, eax
jle short loc_7859e9
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + edi*4]
mov dword ptr [ebp + 0Ch], edi
lea edi, [edi + edi*1 + 1]
cmp edi, dword ptr [ebp + 010h]
mov dword ptr [esi + ecx*4], eax
jb short loc_78599f
loc_7859e9:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [esi + ecx*4], eax
loc_7859f2:
dec dword ptr [ebp + 010h]
jne short loc_785985
pop edi
pop esi
loc_7859f9:
pop ebx
leave
ret 010h
.text ends
end

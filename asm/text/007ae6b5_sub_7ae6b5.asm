.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85a310:byte
public sub_7ae6b5
public loc_7ae722
public loc_7ae72c
public loc_7ae764
public loc_7ae778
public loc_7ae7b1
public loc_7ae7b4
.text segment byte public use32 'CODE'
sub_7ae6b5:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov edi, dword ptr [ecx + 014h]
mov eax, dword ptr [edi + eax*4]
mov edx, dword ptr [eax + 038h]
cmp edx, edx
mov esi, dword ptr [eax + 02Ch]
mov dword ptr [ebp - 0Ch], ecx
jne near ptr loc_7ae7b1
cmp dword ptr [eax + 03Ch], edx
jne near ptr loc_7ae7b1
or edx, 0FFFFFFFFh
cmp esi, edx
je near ptr loc_7ae7b1
mov eax, dword ptr [ecx + 018h]
mov esi, dword ptr [eax + esi*4]
mov eax, dword ptr [esi]
mov ecx, eax
and ecx, 0FF000000h
cmp ecx, 024000000h
jne near ptr loc_7ae7b1
and dword ptr [ebp - 4], 0
and eax, 0FFFFFFh
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jbe near ptr loc_7ae7b1
mov ecx, dword ptr [esi + 010h]
loc_7ae722:
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [ecx], ebx
jne short loc_7ae72c
mov edx, dword ptr [ebp - 4]
loc_7ae72c:
inc dword ptr [ebp - 4]
add ecx, 4
cmp dword ptr [ebp - 4], eax
jb short loc_7ae722
cmp edx, -1
je short loc_7ae7b1
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebp - 8]
lea ebx, [eax + edx*4]
add edx, ecx
lea edx, [eax + edx*4]
mov ecx, dword ptr [edx]
mov ecx, dword ptr [edi + ecx*4]
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_7ae764
mov ecx, ebx
jmp short loc_7ae778
loc_7ae764:
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [edi + ecx*4]
mov ecx, dword ptr [ecx]
mov eax, dword ptr [eax + ecx*4]
test byte ptr [eax + 4], 080h
je short loc_7ae7b1
mov ecx, edx
mov edx, ebx
loc_7ae778:
mov eax, dword ptr [edx]
mov eax, dword ptr [edi + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp short loc_7ae7b1
mov eax, dword ptr [ecx]
mov ecx, dword ptr [edi + eax*4]
mov ecx, dword ptr [ecx + 020h]
and ecx, 0F0000h
cmp ecx, 080000h
jne short loc_7ae7b1
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], esi
xor eax, eax
jmp short loc_7ae7b4
loc_7ae7b1:
xor eax, eax
inc eax
loc_7ae7b4:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end

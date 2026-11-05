.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5446a0
public loc_5446fa
public loc_544737
public loc_5447a5
.text segment byte public use32 'CODE'
sub_5446a0:
sub esp, 0Ch
push ebx
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi]
xor ebx, ebx
push ebx
call dword ptr [eax + 010h]
mov edx, dword ptr [esi + 040h]
and edx, 0FDFFFFFFh
mov eax, edx
test al, 4
mov dword ptr [esi + 040h], edx
mov byte ptr [esi + 0B8h], bl
je short loc_5446fa
or eax, 8
lea ecx, [esi + 050h]
mov dword ptr [esi + 040h], eax
mov edi, ecx
mov eax, ebx
mov dword ptr [edi], eax
mov ecx, ebx
mov dword ptr [edi + 4], ecx
mov edx, ebx
mov dword ptr [edi + 8], edx
lea edi, [esi + 044h]
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [edi + 8], edx
jmp short loc_544737
loc_5446fa:
mov eax, dword ptr [esi + 0FCh]
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 2
jne short loc_544737
lea ecx, [eax + 044h]
mov edi, dword ptr [ecx]
lea edx, [esi + 044h]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], edi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
add eax, 050h
mov ecx, dword ptr [eax]
lea edx, [esi + 050h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
loc_544737:
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esi + 0100h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
mov al, byte ptr [esi + 036h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
and al, 7
cmp al, 4
mov dword ptr [esi + 0128h], ebx
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0118h], ebx
mov dword ptr [esi + 011Ch], ebx
mov dword ptr [esi + 0120h], ebx
mov dword ptr [ecx + 8], edx
jne short loc_5447a5
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 0Ch]
fstp dword ptr [esi + 09Ch]
loc_5447a5:
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end

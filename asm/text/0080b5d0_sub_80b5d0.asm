.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80b5d0
public loc_80b6a0
public loc_80b6ae
public loc_80b725
.text segment byte public use32 'CODE'
sub_80b5d0:
mov eax, dword ptr [esp + 4]
sub esp, 024h
test eax, eax
push ebx
push ebp
push esi
push edi
je near ptr loc_80b725
mov esi, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 040h]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 010h], ecx
mov eax, 1
mov ecx, ebx
mov edi, dword ptr [esi]
shl eax, cl
lea ebp, [eax + edx*1]
lea ecx, [eax + edi*1]
mov dword ptr [esp + 028h], ebp
mov ebp, dword ptr [esp + 03Ch]
add ebp, eax
mov dword ptr [esp + 02Ch], ebp
mov ebp, dword ptr [esp + 010h]
add eax, ebp
mov ebp, dword ptr [esp + 044h]
sub ecx, dword ptr [ebp]
test ecx, ecx
jle near ptr loc_80b725
mov ecx, dword ptr [esp + 028h]
sub ecx, dword ptr [ebp + 4]
test ecx, ecx
jle near ptr loc_80b725
mov ecx, dword ptr [esp + 02Ch]
sub ecx, dword ptr [ebp + 8]
test ecx, ecx
jle near ptr loc_80b725
sub eax, dword ptr [ebp + 0Ch]
test eax, eax
jle near ptr loc_80b725
sub edi, dword ptr [ebp + 010h]
jns near ptr loc_80b725
sub edx, dword ptr [ebp + 014h]
jns near ptr loc_80b725
mov eax, dword ptr [esp + 03Ch]
mov ecx, dword ptr [ebp + 018h]
sub eax, ecx
jns near ptr loc_80b725
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [ebp + 01Ch]
sub eax, ecx
jns near ptr loc_80b725
test ebx, ebx
jne short loc_80b6a0
mov eax, dword ptr [esp + 038h]
mov dl, byte ptr [esp + 048h]
pop edi
pop esi
pop ebp
mov byte ptr [eax + 018h], dl
pop ebx
add esp, 024h
ret
loc_80b6a0:
mov ecx, dword ptr [esp + 038h]
dec ebx
xor edi, edi
add ecx, 01Ch
mov dword ptr [esp + 038h], ecx
loc_80b6ae:
mov edx, edi
mov eax, dword ptr [esi]
sar edx, 3
and edx, 1
mov ecx, ebx
shl edx, cl
add edx, eax
mov eax, edi
sar eax, 2
and eax, 1
mov dword ptr [esp + 014h], edx
shl eax, cl
mov ecx, dword ptr [esi + 4]
mov edx, edi
sar edx, 1
and edx, 1
add eax, ecx
mov ecx, ebx
shl edx, cl
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 8]
add edx, eax
mov eax, edi
and eax, 1
mov dword ptr [esp + 01Ch], edx
shl eax, cl
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esp + 014h]
add eax, ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 038h]
push ecx
push ebp
mov ecx, dword ptr [eax]
push ebx
push edx
push ecx
call near ptr sub_80b5d0
mov ecx, dword ptr [esp + 04Ch]
add esp, 014h
inc edi
add ecx, 4
cmp edi, 010h
mov dword ptr [esp + 038h], ecx
jl short loc_80b6ae
loc_80b725:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h
.text ends
end

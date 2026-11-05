.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jzero_far@D3DX@@YGXPAXI@Z:near
public sub_5c8b70
public loc_5c8bb0
public loc_5c8bc0
public loc_5c8c10
public loc_5c8c29
public loc_5c8c46
public loc_5c8c49
public loc_5c8c80
public loc_5c8c97
public loc_5c8cb0
public loc_5c8ce6
public loc_5c8cff
public loc_5c8d29
public loc_5c8d3e
public loc_5c8d55
public loc_5c8da6
public loc_5c8dbe
public loc_5c8dce
public loc_5c8dd1
public loc_5c8de9
.text segment byte public use32 'CODE'
sub_5c8b70:
sub esp, 034h
push ebx
push ebp
mov ebp, dword ptr [esp + 040h]
mov ebx, dword ptr [ebp + 0138h]
mov eax, dword ptr [ebp + 011Ch]
dec ebx
dec eax
push esi
mov esi, dword ptr [ebp + 0188h]
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 018h]
cmp eax, ecx
push edi
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 034h], ebx
mov dword ptr [esp + 010h], eax
jge near ptr loc_5c8d55
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c8bb0:
mov edi, dword ptr [esi + 014h]
cmp edi, ebx
mov dword ptr [esp + 014h], edi
ja near ptr loc_5c8d3e
nop
loc_5c8bc0:
mov eax, dword ptr [ebp + 0140h]
mov ecx, dword ptr [esi + 020h]
shl eax, 7
add esi, 020h
push eax
push ecx
call near ptr ?jzero_far@D3DX@@YGXPAXI@Z
mov edx, dword ptr [ebp + 0198h]
push esi
push ebp
call dword ptr [edx + 4]
add esp, 010h
test al, al
je near ptr loc_5c8da6
mov eax, dword ptr [ebp + 0124h]
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 030h], ecx
jle near ptr loc_5c8d29
lea eax, [ebp + 0128h]
mov dword ptr [esp + 020h], eax
mov edi, edi
loc_5c8c10:
mov edx, dword ptr [esp + 020h]
mov esi, dword ptr [edx]
mov al, byte ptr [esi + 030h]
test al, al
jne short loc_5c8c29
add ecx, dword ptr [esi + 03Ch]
mov dword ptr [esp + 01Ch], ecx
jmp near ptr loc_5c8cff
loc_5c8c29:
mov eax, dword ptr [esi + 4]
mov edx, dword ptr [ebp + 019Ch]
shl eax, 2
cmp edi, ebx
mov edx, dword ptr [edx + eax*1 + 4]
mov dword ptr [esp + 03Ch], edx
jae short loc_5c8c46
mov edx, dword ptr [esi + 034h]
jmp short loc_5c8c49
loc_5c8c46:
mov edx, dword ptr [esi + 044h]
loc_5c8c49:
mov edi, dword ptr [esp + 04Ch]
mov eax, dword ptr [eax + edi*1]
mov edi, dword ptr [esi + 040h]
imul edi, dword ptr [esp + 014h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esi + 024h]
imul edx, dword ptr [esp + 010h]
lea ebx, [eax + edx*4]
mov edx, dword ptr [esi + 038h]
xor eax, eax
test edx, edx
mov dword ptr [esp + 040h], edi
mov dword ptr [esp + 02Ch], eax
jle near ptr loc_5c8cff
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c8c80:
mov edx, dword ptr [esp + 038h]
cmp dword ptr [ebp + 080h], edx
jb short loc_5c8c97
mov edx, dword ptr [esp + 010h]
add edx, eax
cmp edx, dword ptr [esi + 048h]
jge short loc_5c8ce6
loc_5c8c97:
mov edx, dword ptr [esp + 024h]
test edx, edx
jle short loc_5c8ce6
mov eax, dword ptr [esp + 018h]
lea ebp, [eax + ecx*4 + 020h]
mov dword ptr [esp + 028h], edx
jmp short loc_5c8cb0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c8cb0:
mov ecx, dword ptr [ebp]
mov edx, dword ptr [esp + 048h]
push edi
push ebx
push ecx
push esi
push edx
call dword ptr [esp + 050h]
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [esp + 03Ch]
add esp, 014h
add edi, edx
add ebp, 4
dec eax
mov dword ptr [esp + 028h], eax
jne short loc_5c8cb0
mov eax, dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 048h]
loc_5c8ce6:
add ecx, dword ptr [esi + 034h]
mov edx, dword ptr [esi + 024h]
lea ebx, [ebx + edx*4]
mov edx, dword ptr [esi + 038h]
inc eax
cmp eax, edx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 02Ch], eax
jl short loc_5c8c80
loc_5c8cff:
mov eax, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 020h]
mov edx, dword ptr [ebp + 0124h]
mov ebx, dword ptr [esp + 034h]
mov edi, dword ptr [esp + 014h]
inc eax
add esi, 4
cmp eax, edx
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 020h], esi
jl near ptr loc_5c8c10
loc_5c8d29:
mov esi, dword ptr [esp + 018h]
inc edi
cmp edi, ebx
mov dword ptr [esp + 014h], edi
jbe near ptr loc_5c8bc0
mov eax, dword ptr [esp + 010h]
loc_5c8d3e:
mov dword ptr [esi + 014h], 0
mov ecx, dword ptr [esi + 01Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5c8bb0
loc_5c8d55:
mov edx, dword ptr [ebp + 088h]
mov ecx, dword ptr [ebp + 080h]
inc edx
mov dword ptr [ebp + 088h], edx
mov edx, dword ptr [ebp + 011Ch]
inc ecx
cmp ecx, edx
mov dword ptr [ebp + 080h], ecx
jae short loc_5c8de9
mov edi, dword ptr [ebp + 0124h]
mov eax, dword ptr [ebp + 0188h]
mov esi, 1
cmp edi, esi
jle short loc_5c8dbe
pop edi
mov dword ptr [eax + 01Ch], esi
pop esi
xor ecx, ecx
pop ebp
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov eax, 3
pop ebx
add esp, 034h
ret
loc_5c8da6:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 014h], edi
pop edi
pop esi
pop ebp
mov dword ptr [eax + 018h], ecx
xor eax, eax
pop ebx
add esp, 034h
ret
loc_5c8dbe:
dec edx
cmp ecx, edx
mov edx, dword ptr [ebp + 0128h]
jae short loc_5c8dce
mov ecx, dword ptr [edx + 0Ch]
jmp short loc_5c8dd1
loc_5c8dce:
mov ecx, dword ptr [edx + 048h]
loc_5c8dd1:
pop edi
mov dword ptr [eax + 01Ch], ecx
pop esi
xor ecx, ecx
pop ebp
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov eax, 3
pop ebx
add esp, 034h
ret
loc_5c8de9:
mov edx, dword ptr [ebp + 0190h]
push ebp
call dword ptr [edx + 0Ch]
add esp, 4
pop edi
pop esi
pop ebp
mov eax, 4
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

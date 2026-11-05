.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_66d550
public loc_66d5b0
public loc_66d5e8
public loc_66d600
public loc_66d614
public loc_66d625
public loc_66d637
public loc_66d650
public loc_66d6aa
.text segment byte public use32 'CODE'
sub_66d550:
sub esp, 044h
push edi
mov edi, dword ptr [ecx]
dec edi
test edi, edi
mov dword ptr [esp + 010h], 0
jle near ptr loc_66d6aa
lea eax, [edi + edi*4]
shl eax, 3
lea edx, [eax + ecx*1 + 4]
mov dword ptr [esp + 018h], edx
lea edx, [ecx + 4]
mov dword ptr [esp + 0Ch], edx
lea edx, [edi + edi*2 + 051h]
lea edx, [ecx + edx*4]
mov dword ptr [esp + 4], edx
lea edx, [esp + 020h]
sub eax, edx
lea eax, [eax + ecx*1 + 4]
push ebx
mov dword ptr [esp + 020h], eax
push ebp
mov eax, 0FFFFFFFCh
push esi
lea esi, [ecx + 0144h]
sub eax, ecx
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 014h], eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_66d5b0:
mov ebx, dword ptr [esp + 010h]
mov ebp, dword ptr [ebx]
mov edx, esi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [esi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [esi + 8], ebx
mov esi, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 018h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
mov esi, dword ptr [esp + 014h]
mov eax, ebx
lea edx, [esp + esi*1 + 02Ch]
loc_66d5e8:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_66d5e8
lea edx, [ebx + 018h]
mov eax, edx
lea esi, [esp + esi*1 + 02Ch]
jmp short loc_66d600
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_66d600:
mov cl, byte ptr [eax]
mov byte ptr [esi + eax*1], cl
inc eax
test cl, cl
jne short loc_66d600
mov ebp, dword ptr [esp + 024h]
mov esi, ebx
mov eax, ebp
sub esi, ebp
loc_66d614:
mov cl, byte ptr [eax]
mov byte ptr [esi + eax*1], cl
inc eax
test cl, cl
jne short loc_66d614
lea esi, [ebp + 018h]
mov eax, esi
sub edx, eax
loc_66d625:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_66d625
mov ebx, dword ptr [esp + 028h]
lea eax, [esp + 02Ch]
loc_66d637:
mov cl, byte ptr [eax]
mov byte ptr [ebx + eax*1], cl
inc eax
test cl, cl
jne short loc_66d637
mov edx, esi
lea ecx, [esp + 044h]
lea eax, [esp + 044h]
sub edx, ecx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_66d650:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_66d650
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 020h]
mov ecx, 028h
sub edx, ecx
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esp + 018h]
add edx, ecx
inc eax
add esi, 0Ch
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 010h]
dec edi
sub edx, 0Ch
sub ebp, ecx
sub ebx, ecx
cmp eax, edi
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 028h], ebx
jl near ptr loc_66d5b0
pop esi
pop ebp
pop ebx
loc_66d6aa:
pop edi
add esp, 044h
ret
db 090h
.text ends
end

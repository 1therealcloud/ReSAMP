.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_44E610
public loc_44e630
public loc_44e647
public loc_44e64b
public loc_44e660
public loc_44e675
public loc_44e690
public loc_44e6a0
public loc_44e6b7
public loc_44e6bb
public loc_44e6bf
public loc_44e6d0
public loc_44e6de
public loc_44e6f1
public loc_44e700
public loc_44e710
public loc_44e75a
public loc_44e75e
public loc_44e772
.text segment byte public use32 'CODE'
_sub_44E610:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
push edi
mov dword ptr [esp + 018h], ecx
lea esi, [ecx + 010C4h]
mov edi, 040h
mov edi, edi
loc_44e630:
movzx eax, byte ptr [esp + 024h]
sub eax, 0
je short loc_44e647
dec eax
jne short loc_44e64b
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi - 0120h]
jmp short loc_44e64b
loc_44e647:
mov ebp, dword ptr [esi]
xor ebx, ebx
loc_44e64b:
cmp ebx, ebp
jge short loc_44e675
mov eax, ebx
mov edx, ebp
imul eax, eax, 01Ch
sub edx, ebx
jmp short loc_44e660
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44e660:
mov ecx, dword ptr [esi - 08C0h]
mov byte ptr [ecx + eax*1 + 017h], 0
add eax, 01Ch
dec edx
jne short loc_44e660
mov ecx, dword ptr [esp + 018h]
loc_44e675:
add esi, 4
dec edi
jne short loc_44e630
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 010h], 0
jmp short loc_44e690
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_44e690:
inc dword ptr [esp + 010h]
xor edi, edi
lea esi, [ecx + 010C4h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44e6a0:
movzx eax, byte ptr [esp + 024h]
sub eax, 0
je short loc_44e6b7
dec eax
jne short loc_44e6bf
mov ebx, dword ptr [esi]
mov ebp, dword ptr [esi - 0120h]
jmp short loc_44e6bb
loc_44e6b7:
mov ebp, dword ptr [esi]
xor ebx, ebx
loc_44e6bb:
mov dword ptr [esp + 014h], ebx
loc_44e6bf:
cmp ebx, ebp
mov edx, ebx
jge short loc_44e6de
mov eax, ebx
imul eax, eax, 01Ch
add eax, dword ptr [esi - 08C0h]
loc_44e6d0:
cmp byte ptr [eax + 017h], 0
je short loc_44e6f1
inc edx
add eax, 01Ch
cmp edx, ebp
jl short loc_44e6d0
loc_44e6de:
inc edi
add esi, 4
cmp edi, 040h
jl short loc_44e6a0
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 4
loc_44e6f1:
mov dl, byte ptr [esp + 010h]
mov esi, eax
mov dword ptr [eax], 0
mov byte ptr [eax + 017h], dl
loc_44e700:
mov edx, esi
mov al, byte ptr [edx + 018h]
mov esi, dword ptr [esi]
xor edi, edi
test al, 0Fh
jbe short loc_44e772
xor eax, eax
nop
loc_44e710:
movsx ecx, word ptr [edx + 010h]
movzx ebx, word ptr [edx + 012h]
add ecx, eax
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + ebx*4 + 0A44h]
mov ebx, dword ptr [esp + 01Ch]
mov eax, dword ptr [eax + ebx*4]
movzx ebx, ax
mov dword ptr [esp + 01Ch], eax
shr eax, 010h
imul eax, eax, 01Ch
add eax, dword ptr [ecx + ebx*4 + 0804h]
mov bl, byte ptr [eax + 017h]
test bl, bl
jne short loc_44e75e
mov bl, byte ptr [esp + 010h]
test bl, bl
mov byte ptr [eax + 017h], bl
jne short loc_44e75a
mov byte ptr [eax + 017h], 080h
loc_44e75a:
mov dword ptr [eax], esi
mov esi, eax
loc_44e75e:
xor ebx, ebx
mov bl, byte ptr [edx + 018h]
inc edi
movsx eax, di
and ebx, 0Fh
cmp eax, ebx
jl short loc_44e710
mov ebx, dword ptr [esp + 014h]
loc_44e772:
test esi, esi
jne short loc_44e700
jmp near ptr loc_44e690
db 090h,090h,090h,090h,090h
.text ends
end

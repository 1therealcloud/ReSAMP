.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
public _ZN9CPathFind20SetLinksBridgeLightsEffffb
public loc_44d980
public loc_44d9a0
public loc_44da07
public loc_44da09
public loc_44da13
.text segment byte public use32 'CODE'
_ZN9CPathFind20SetLinksBridgeLightsEffffb:
push ebx
mov bl, byte ptr [esp + 018h]
push ebp
push esi
push edi
lea edx, [ecx + 01304h]
mov ebp, 040h
jmp short loc_44d980
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_44d980:
mov eax, dword ptr [edx - 0B00h]
test eax, eax
je near ptr loc_44da13
mov eax, dword ptr [edx]
xor edi, edi
test eax, eax
jle short loc_44da13
xor esi, esi
jmp short loc_44d9a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44d9a0:
mov ecx, dword ptr [edx - 09E0h]
movsx eax, word ptr [ecx + esi*1]
add ecx, esi
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_44da07
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_44da09
movsx eax, word ptr [ecx + 2]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_44da07
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_44da09
mov al, bl
shl al, 2
xor al, byte ptr [ecx + 0Ch]
and al, 4
xor byte ptr [ecx + 0Ch], al
jmp short loc_44da09
loc_44da07:
fstp st(0)
loc_44da09:
mov eax, dword ptr [edx]
inc edi
add esi, 0Eh
cmp edi, eax
jl short loc_44d9a0
loc_44da13:
add edx, 4
dec ebp
jne near ptr loc_44d980
pop edi
pop esi
pop ebp
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

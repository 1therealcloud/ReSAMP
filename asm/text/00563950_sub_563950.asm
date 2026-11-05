.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_563950
public loc_563960
public loc_56396e
public loc_563971
public loc_563998
public loc_5639a6
public loc_5639a9
public loc_5639c4
public loc_5639cb
.text segment byte public use32 'CODE'
sub_563950:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
sub esp, 0Ch
test ecx, ecx
je short loc_5639cb
push esi
mov edi, edi
loc_563960:
mov edx, dword ptr [ecx]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_56396e
add eax, 030h
jmp short loc_563971
loc_56396e:
lea eax, [edx + 4]
loc_563971:
mov esi, dword ptr [eax]
mov dword ptr [esp + 4], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [esp + 0Ch], eax
mov eax, esi
test eax, eax
je short loc_5639c4
xor ecx, ecx
mov cx, word ptr [edx + 022h]
mov dword ptr [esp + 014h], ecx
loc_563998:
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_5639a6
lea ecx, [edx + 030h]
jmp short loc_5639a9
loc_5639a6:
add ecx, 4
loc_5639a9:
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax + 4]
test eax, eax
mov dword ptr [esp + 4], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], ecx
jne short loc_563998
loc_5639c4:
mov ecx, esi
test ecx, ecx
jne short loc_563960
pop esi
loc_5639cb:
add esp, 0Ch
ret
db 090h
.text ends
end

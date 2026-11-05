.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb
public loc_562010
public loc_562019
public loc_562030
public loc_562085
public loc_562099
public loc_5620ab
public loc_5620ae
public loc_5620b3
public loc_5620b8
public loc_5620bd
public loc_5620c2
public loc_5620c7
public loc_5620ca
public loc_562110
.text segment byte public use32 'CODE'
_ZN7CWanted11AddCrimeToQE10eCrimeTypeiRK7CVectorbb:
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 010h]
xor eax, eax
lea edx, [ecx + 038h]
loc_562010:
cmp dword ptr [edx - 4], edi
jne short loc_562019
cmp dword ptr [edx], esi
je short loc_562085
loc_562019:
inc eax
add edx, 01Ch
cmp eax, 010h
jl short loc_562010
xor edx, edx
lea eax, [ecx + 050h]
jmp short loc_562030
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_562030:
mov ebx, dword ptr [eax - 01Ch]
test ebx, ebx
je near ptr loc_5620ca
cmp dword ptr [eax], 0
je short loc_5620ab
mov ebx, dword ptr [eax + 01Ch]
test ebx, ebx
je short loc_5620ae
mov ebx, dword ptr [eax + 038h]
test ebx, ebx
je short loc_5620b3
mov ebx, dword ptr [eax + 054h]
test ebx, ebx
je short loc_5620b8
mov ebx, dword ptr [eax + 070h]
test ebx, ebx
je short loc_5620bd
mov ebx, dword ptr [eax + 08Ch]
test ebx, ebx
je short loc_5620c2
mov ebx, dword ptr [eax + 0A8h]
test ebx, ebx
je short loc_5620c7
add edx, 8
add eax, 0E0h
cmp edx, 010h
jl short loc_562030
pop edi
pop esi
xor al, al
pop ebx
ret 014h
loc_562085:
imul eax, eax, 01Ch
lea eax, [eax + ecx*1 + 04Ch]
cmp byte ptr [eax], 0
je short loc_562099
pop edi
pop esi
mov al, 1
pop ebx
ret 014h
loc_562099:
mov cl, byte ptr [esp + 01Ch]
test cl, cl
je short loc_562110
pop edi
pop esi
mov byte ptr [eax], cl
xor al, al
pop ebx
ret 014h
loc_5620ab:
inc edx
jmp short loc_5620ca
loc_5620ae:
add edx, 2
jmp short loc_5620ca
loc_5620b3:
add edx, 3
jmp short loc_5620ca
loc_5620b8:
add edx, 4
jmp short loc_5620ca
loc_5620bd:
add edx, 5
jmp short loc_5620ca
loc_5620c2:
add edx, 6
jmp short loc_5620ca
loc_5620c7:
add edx, 7
loc_5620ca:
cmp edx, 010h
jge short loc_562110
mov eax, edx
imul eax, eax, 01Ch
add eax, ecx
add edx, 2
imul edx, edx, 01Ch
mov dword ptr [edx + ecx*1], esi
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 034h], edi
mov esi, dword ptr [edx]
lea ecx, [eax + 040h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dl, byte ptr [esp + 01Ch]
mov dword ptr [eax + 03Ch], ecx
mov cl, byte ptr [esp + 020h]
mov byte ptr [eax + 04Ch], dl
mov byte ptr [eax + 04Dh], cl
loc_562110:
pop edi
pop esi
xor al, al
pop ebx
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

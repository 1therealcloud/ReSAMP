.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_781f90:near
public sub_782035
public loc_782046
public loc_782061
public loc_782063
public loc_782088
public loc_782090
public loc_782096
public loc_7820a2
public loc_7820a7
public loc_7820b0
.text segment byte public use32 'CODE'
sub_782035:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
push esi
push edi
mov edi, ecx
lea esi, [ebp - 4]
jmp short loc_782090
loc_782046:
cmp dword ptr [edi + 4], 1
jne short loc_7820a7
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_782061
mov ecx, eax
call near ptr sub_781f90
jmp short loc_782063
loc_782061:
xor eax, eax
loc_782063:
test eax, eax
mov dword ptr [esi], eax
je short loc_7820b0
mov ecx, dword ptr [edi + 010h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je short loc_782088
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi]
cmp dword ptr [eax + 8], 0
je short loc_782096
loc_782088:
mov esi, dword ptr [esi]
mov edi, dword ptr [edi + 0Ch]
add esi, 0Ch
loc_782090:
test edi, edi
jne short loc_782046
jmp short loc_7820b0
loc_782096:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_7820a2
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7820a2:
and dword ptr [esi], 0
jmp short loc_7820b0
loc_7820a7:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
mov dword ptr [esi], eax
loc_7820b0:
mov eax, dword ptr [ebp - 4]
pop edi
pop esi
leave
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7a3a3f
public loc_7a3b10
public loc_7a3b5c
public loc_7a3b74
.text segment byte public use32 'CODE'
sub_7a3a3f:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 8]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push dword ptr [ebp + 8]
and edi, 0FFFFFFh
mov ebx, edi
sub ebx, eax
lea edx, [ecx + edi*4]
neg ebx
sbb ebx, ebx
and ebx, edx
lea edx, [edi + edi*1]
cmp edx, eax
mov dword ptr [ebp - 0Ch], ecx
lea ecx, [ecx + edi*8]
sbb eax, eax
and eax, ecx
mov ecx, esi
mov dword ptr [ebp - 010h], eax
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7a3b74
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
movzx eax, byte ptr [eax + 051h]
mov edx, dword ptr [esi]
mov dword ptr [ebp + 8], eax
and eax, 07FFh
or eax, 0B0000000h
push 0F0000h
push eax
mov ecx, esi
mov dword ptr [ebp - 4], eax
call dword ptr [edx + 054h]
test eax, eax
jl near ptr loc_7a3b74
test ebx, ebx
je short loc_7a3b10
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp + 8]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [ebx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl near ptr loc_7a3b74
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
push 0F0000h
push edi
push ebx
mov ecx, esi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7a3b74
push dword ptr [ebp + 8]
mov eax, dword ptr [esi]
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7a3b74
loc_7a3b10:
mov ebx, dword ptr [ebp - 010h]
test ebx, ebx
je short loc_7a3b5c
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp + 8]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [ebx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7a3b74
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
push 0F0000h
push edi
push ebx
mov ecx, esi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7a3b74
push dword ptr [ebp + 8]
mov eax, dword ptr [esi]
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7a3b74
loc_7a3b5c:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7a3b74
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a3b74
xor eax, eax
loc_7a3b74:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end

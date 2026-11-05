.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5526a0:near
public sub_552980
public loc_552996
public loc_5529a8
public loc_5529b0
public loc_5529d3
.text segment byte public use32 'CODE'
sub_552980:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, ecx
push esi
mov esi, dword ptr [ebp + 010h]
test esi, esi
push edi
mov dword ptr [esp + 010h], ebp
je short loc_5529a8
loc_552996:
mov eax, dword ptr [esi]
push eax
push ebx
call dword ptr [esp + 024h]
mov esi, dword ptr [esi + 4]
add esp, 8
test esi, esi
jne short loc_552996
loc_5529a8:
xor esi, esi
add ebp, 014h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5529b0:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_5529d3
mov ecx, dword ptr [esp + 010h]
push esi
push ebx
call near ptr sub_5526a0
test al, al
je short loc_5529d3
mov ecx, dword ptr [esp + 01Ch]
push ecx
push ebx
mov ecx, edi
call near ptr sub_552980
loc_5529d3:
inc esi
add ebp, 4
cmp esi, 4
jl short loc_5529b0
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

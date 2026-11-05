.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
extern sub_7d4720:near
extern sub_7deb80:near
public sub_7d4660
public loc_7d4677
public loc_7d4681
public loc_7d468f
public loc_7d46d1
public loc_7d46fc
.text segment byte public use32 'CODE'
sub_7d4660:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
xor esi, esi
xor edi, edi
test eax, eax
mov dword ptr [esp + 010h], edi
je short loc_7d4677
mov esi, dword ptr [eax]
loc_7d4677:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_7d4681
mov edi, dword ptr [eax]
loc_7d4681:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_7d468f
mov eax, dword ptr [eax]
mov dword ptr [esp + 010h], eax
loc_7d468f:
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [esi + 01F0h]
mov ebp, dword ptr [esi + 01E8h]
push ecx
push edi
push esi
call near ptr sub_7d4720
add esp, 0Ch
test edi, edi
je short loc_7d46d1
push -1
push 04000h
push edi
push esi
call near ptr sub_7d3010
push ebp
push ebx
push edi
call near ptr sub_7deb80
mov edx, dword ptr [esp + 038h]
add esp, 01Ch
mov dword ptr [edx], 0
loc_7d46d1:
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_7d46fc
push -1
push 04000h
push edi
push esi
call near ptr sub_7d3010
push ebp
push ebx
push edi
call near ptr sub_7deb80
mov eax, dword ptr [esp + 03Ch]
add esp, 01Ch
mov dword ptr [eax], 0
loc_7d46fc:
push ebp
push ebx
push esi
call near ptr sub_7deb80
mov ecx, dword ptr [esp + 024h]
add esp, 0Ch
pop edi
pop esi
pop ebp
mov dword ptr [ecx], 0
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

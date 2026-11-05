.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern radius:byte
extern sub_5f7f40:near
extern sub_66a320:near
extern sub_671fe0:near
public sub_672080
public loc_6720aa
public loc_6720ad
public loc_6720e2
public loc_67210c
public loc_672112
public loc_672147
public loc_67216b
.text segment byte public use32 'CODE'
sub_672080:
mov eax, dword ptr [esp + 4]
sub esp, 080h
push ebx
push esi
mov esi, dword ptr [eax + 047Ch]
mov ebx, ecx
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [eax + 014h]
add esi, 0130h
test ecx, ecx
push edi
je short loc_6720aa
lea eax, [ecx + 030h]
jmp short loc_6720ad
loc_6720aa:
add eax, 4
loc_6720ad:
mov ecx, dword ptr ds:[radius]
push ebp
push 0FFh
push 0
push 0
push eax
push ecx
mov ecx, dword ptr [esp + 0ACh]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
xor eax, eax
mov ecx, 010h
lea edi, [esp + 010h]
mov ebp, esi
lea edx, [esp + 050h]
rep stosd
sub ebp, edx
xor edi, edi
loc_6720e2:
mov ecx, dword ptr [ebx + 0Ch]
lea esi, [esp + edi*1 + 050h]
mov eax, dword ptr [esi + ebp*1]
cmp eax, ecx
je short loc_67210c
push eax
mov eax, dword ptr [esp + 098h]
push eax
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_67210c
mov ecx, dword ptr [esi + ebp*1]
mov dword ptr [esi], ecx
jmp short loc_672112
loc_67210c:
mov dword ptr [esi], 0
loc_672112:
add edi, 4
cmp edi, 040h
jl short loc_6720e2
mov esi, dword ptr [esp + 098h]
mov edx, dword ptr [ebx + 0Ch]
mov edi, dword ptr [esp + 094h]
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 054h]
push ecx
push esi
push edi
mov ecx, ebx
mov dword ptr [esp + 020h], edx
call near ptr sub_671fe0
test al, al
pop ebp
je short loc_67216b
loc_672147:
lea edx, [esp + 0Ch]
push edx
push esi
mov ecx, ebx
call near ptr sub_66a320
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 050h]
push ecx
push esi
push edi
mov ecx, ebx
call near ptr sub_671fe0
test al, al
jne short loc_672147
loc_67216b:
pop edi
pop esi
pop ebx
add esp, 080h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

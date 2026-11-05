.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern WMMEDIATYPE_Audio:byte
public sub_502990
public loc_5029bc
public loc_5029f0
public loc_502a5b
public loc_502a7c
public loc_502a8e
public loc_502aa0
.text segment byte public use32 'CODE'
sub_502990:
sub esp, 020h
push ebp
mov ebp, dword ptr [esp + 028h]
push esi
push edi
xor edi, edi
cmp ebp, edi
mov esi, ecx
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 010h], edi
jne short loc_5029bc
pop edi
pop esi
mov eax, 080070057h
pop ebp
add esp, 020h
ret 4
loc_5029bc:
mov eax, dword ptr [ebp]
push ebx
lea ecx, [esp + 014h]
push ecx
push ebp
call dword ptr [eax + 020h]
mov ebx, eax
cmp ebx, edi
jl near ptr loc_502aa0
cmp dword ptr [esp + 014h], edi
mov word ptr [esi + 020024h], di
mov dword ptr [esp + 034h], edi
jbe near ptr loc_502a8e
jmp short loc_5029f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5029f0:
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [ebp]
lea eax, [esp + 010h]
push eax
push ecx
push ebp
call dword ptr [edx + 024h]
mov ebx, eax
cmp ebx, edi
jl near ptr loc_502a8e
mov eax, dword ptr [esp + 010h]
lea ecx, [esp + 018h]
push ecx
mov dword ptr [esp + 01Ch], edi
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 010h]
mov ebx, eax
cmp ebx, edi
jl short loc_502a8e
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
lea ecx, [esp + 020h]
push ecx
push eax
call dword ptr [edx + 0Ch]
mov ebx, eax
cmp ebx, edi
jl short loc_502a8e
mov ecx, 4
lea edi, [esp + 020h]
mov esi, offset WMMEDIATYPE_Audio
xor edx, edx
repe cmpsd
je short loc_502a7c
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_502a5b
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_502a5b:
mov eax, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 014h]
inc eax
xor edi, edi
cmp eax, ecx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 034h], eax
jb near ptr loc_5029f0
jmp short loc_502a8e
loc_502a7c:
mov dx, word ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov word ptr [eax + 020024h], dx
xor edi, edi
loc_502a8e:
mov ecx, dword ptr [esp + 01Ch]
cmp word ptr [ecx + 020024h], di
jne short loc_502aa0
mov ebx, 080070057h
loc_502aa0:
mov eax, ebx
pop ebx
pop edi
pop esi
pop ebp
add esp, 020h
ret 4
db 090h,090h,090h,090h
.text ends
end

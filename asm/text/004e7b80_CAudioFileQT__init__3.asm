.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_81a3c0:near
public _CAudioFileQT__init__3
public loc_4e7ba5
public loc_4e7be8
public loc_4e7bf7
public loc_4e7c2c
public loc_4e7c3c
.text segment byte public use32 'CODE'
_CAudioFileQT__init__3:
sub esp, 0Ch
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 050h]
xor ebx, ebx
cmp eax, ecx
push edi
jl short loc_4e7ba5
mov byte ptr [esi + 058h], bl
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 030h], ebx
loc_4e7ba5:
cmp byte ptr [esi + 058h], bl
je near ptr loc_4e7c3c
push ebx
lea ecx, [esp + 014h]
push ecx
push ebx
push ebx
push ebx
lea edx, [esp + 020h]
push edx
lea ecx, [esp + 02Ch]
push ecx
mov ecx, dword ptr [esi + 044h]
push eax
mov eax, dword ptr [esi + 054h]
lea edx, [esp + 040h]
push edx
mov edx, dword ptr [esi + 048h]
push eax
push ecx
push edx
call near ptr sub_81a3c0
add esp, 030h
test ax, ax
mov eax, dword ptr [esp + 020h]
jne short loc_4e7be8
cmp eax, ebx
jne short loc_4e7bf7
loc_4e7be8:
mov byte ptr [esi + 058h], bl
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 030h], ebx
loc_4e7bf7:
mov ecx, dword ptr [esp + 0Ch]
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
imul ecx, edi
add edx, ecx
mov dword ptr [esi + 010h], ecx
cmp byte ptr [esi + 059h], bl
mov dword ptr [esi + 04Ch], edx
mov dword ptr [esi + 024h], eax
je short loc_4e7c2c
cdq
idiv edi
pop edi
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [eax], esi
mov al, byte ptr [esi + 058h]
pop esi
pop ebx
add esp, 0Ch
ret
loc_4e7c2c:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], esi
mov al, byte ptr [esi + 058h]
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
loc_4e7c3c:
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx], esi
mov al, byte ptr [esi + 058h]
pop edi
pop esi
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end

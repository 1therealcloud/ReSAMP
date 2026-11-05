.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_420920:near
extern sub_671ef0:near
public sub_674560
public loc_6745f8
public loc_6745fc
public loc_6745ff
.text segment byte public use32 'CODE'
sub_674560:
sub esp, 8
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0384h
jne near ptr loc_6745ff
db 066h,081h,07Eh,01Ch,0FFh,0FFh ; cmp word ptr [esi + 0x1c], 0xffff
push ebx
push ebp
lea ebp, [esi + 01Ch]
push edi
je short loc_6745fc
mov edi, dword ptr [esp + 01Ch]
push ebp
push edi
mov ecx, esi
call near ptr sub_671ef0
test al, al
je short loc_6745fc
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 0
push edi
call dword ptr [edx + 018h]
mov ecx, dword ptr [ebp]
mov dl, byte ptr [esi + 010h]
mov eax, dword ptr [esi + 018h]
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esp + 010h], dl
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 020h]
push edx
mov edx, dword ptr [esp + 018h]
lea ecx, [esp + 01Ch]
push ecx
lea ebx, [esi + 018h]
push edx
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 038h]
lea eax, [esp + 01Ch]
push eax
push edi
mov ecx, esi
call near ptr sub_671ef0
test al, al
jne short loc_6745f8
push ebx
lea ecx, [esp + 020h]
call near ptr sub_420920
test al, al
je short loc_6745fc
loc_6745f8:
or byte ptr [esi + 024h], 8
loc_6745fc:
pop edi
pop ebp
pop ebx
loc_6745ff:
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

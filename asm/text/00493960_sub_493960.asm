.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_493280:near
extern unk_a94d68:byte
extern unk_a94d6c:byte
extern unk_a95148:byte
public sub_493960
public loc_493980
public loc_493983
public loc_4939a0
public loc_4939b7
public loc_4939cc
.text segment byte public use32 'CODE'
sub_493960:
mov ecx, dword ptr [esp + 4]
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 018h]
mov dword ptr [ebx], 0FFFFFFFFh
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
push edi
je short loc_493980
add eax, 030h
jmp short loc_493983
loc_493980:
lea eax, [ecx + 4]
loc_493983:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
xor edi, edi
mov esi, offset unk_a94d68
mov edi, edi
loc_4939a0:
cmp byte ptr [esi], 0
je short loc_4939b7
lea ecx, [esp + 0Ch]
push edi
push ecx
call near ptr sub_493280
add esp, 8
test al, al
jne short loc_4939cc
loc_4939b7:
add esi, 07Ch
inc edi
cmp esi, offset unk_a95148
jl short loc_4939a0
pop edi
pop esi
xor al, al
pop ebx
add esp, 0Ch
ret
loc_4939cc:
mov edx, edi
imul edx, edx, 07Ch
movzx eax, word ptr [edx + unk_a94d6c]
shl eax, 010h
or eax, edi
pop edi
mov dword ptr [ebx], eax
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

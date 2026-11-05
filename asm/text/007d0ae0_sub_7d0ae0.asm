.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dec70:near
extern sub_7dff00:near
public sub_7d0ae0
.text segment byte public use32 'CODE'
sub_7d0ae0:
sub esp, 040h
push ebx
mov ebx, dword ptr [esp + 048h]
push ebp
push esi
lea eax, [ebx + 074h]
push edi
push eax
call near ptr sub_7dff00
mov ecx, dword ptr [ebx + 0ACh]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 0ECh]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 0E8h]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 0F0h]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 0F4h]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 0F8h]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 0FCh]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 01B0h]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 01B4h]
add esp, 044h
push eax
push ebx
call near ptr sub_7dec70
mov ecx, dword ptr [ebx + 01B8h]
push ecx
push ebx
call near ptr sub_7dec70
mov edx, dword ptr [ebx + 01BCh]
push edx
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [ebx + 01C0h]
push eax
push ebx
call near ptr sub_7dec70
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 030h]
mov edx, dword ptr [ebx + 040h]
mov ebp, dword ptr [ebx + 048h]
add esp, 020h
rep movsd
mov ecx, dword ptr [ebx + 01F0h]
mov esi, dword ptr [ebx + 044h]
mov dword ptr [esp + 054h], ecx
mov ecx, 07Dh
xor eax, eax
mov edi, ebx
rep stosd
mov dword ptr [ebx + 044h], esi
mov ecx, 010h
lea esi, [esp + 010h]
mov edi, ebx
mov dword ptr [ebx + 040h], edx
mov edx, dword ptr [esp + 054h]
rep movsd
mov dword ptr [ebx + 048h], ebp
mov dword ptr [ebx + 01F0h], edx
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

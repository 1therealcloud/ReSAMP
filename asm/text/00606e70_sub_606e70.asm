.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6040d0:near
extern sub_606060:near
public sub_606e70
public loc_606e8d
public loc_606e99
public loc_606ef0
public loc_606f2e
public loc_606f3f
.text segment byte public use32 'CODE'
sub_606e70:
mov al, byte ptr [esp + 024h]
test al, al
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
je short loc_606e8d
mov eax, dword ptr [ebx + 047Ch]
mov eax, dword ptr [eax + 0B8h]
jmp short loc_606e99
loc_606e8d:
mov edx, dword ptr [ebx + 047Ch]
mov eax, dword ptr [edx + 0B4h]
loc_606e99:
cmp eax, -2
mov edi, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 034h]
mov edx, dword ptr [ecx + edx*4 + 0C034h]
push edi
mov word ptr [esi], 0C8h
mov word ptr [edi], 0FFFFh
push esi
jne short loc_606ef0
mov eax, dword ptr [esp + 034h]
imul edx, edx, 03Ch
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
lea ecx, [edx + ecx*1 + 0D4ECh]
call near ptr sub_6040d0
pop edi
pop esi
pop ebx
ret 02Ch
loc_606ef0:
cmp eax, -1
jne short loc_606f3f
cmp byte ptr [ebx + 0484h], 2
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 034h]
push eax
push edx
jne short loc_606f2e
add ecx, 0CB50h
call near ptr sub_606060
pop edi
pop esi
pop ebx
ret 02Ch
loc_606f2e:
add ecx, 0C1B4h
call near ptr sub_606060
pop edi
pop esi
pop ebx
ret 02Ch
loc_606f3f:
mov esi, dword ptr [esp + 034h]
imul eax, eax, 029h
push esi
mov esi, dword ptr [esp + 034h]
push esi
mov esi, dword ptr [esp + 034h]
push esi
mov esi, dword ptr [esp + 034h]
add eax, edx
imul eax, eax, 03Ch
push esi
mov esi, dword ptr [esp + 034h]
push esi
mov esi, dword ptr [esp + 034h]
push esi
lea ecx, [eax + ecx*1 + 4]
call near ptr sub_6040d0
pop edi
pop esi
pop ebx
ret 02Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

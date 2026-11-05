.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
public sub_7d1f60
public loc_7d203a
public loc_7d208a
public loc_7d20a3
.text segment byte public use32 'CODE'
sub_7d1f60:
push ebx
mov ebx, dword ptr [esp + 8]
test ebx, ebx
push ebp
je near ptr loc_7d20a3
mov ebp, dword ptr [esp + 010h]
test ebp, ebp
je near ptr loc_7d20a3
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
mov esi, ecx
inc esi
push esi
push ebx
call near ptr sub_7debd0
mov ecx, esi
mov esi, dword ptr [esp + 024h]
mov dword ptr [ebp + 0A0h], eax
mov edi, eax
mov eax, ecx
mov edx, dword ptr [esp + 02Ch]
shr ecx, 2
rep movsd
mov ecx, eax
mov al, byte ptr [esp + 030h]
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 038h]
mov dword ptr [ebp + 0A4h], ecx
mov cl, byte ptr [esp + 034h]
mov byte ptr [ebp + 0B4h], al
mov byte ptr [ebp + 0B5h], cl
or ecx, 0FFFFFFFFh
xor eax, eax
mov dword ptr [ebp + 0A8h], edx
repne scasb
not ecx
dec ecx
mov esi, ecx
inc esi
push esi
push ebx
call near ptr sub_7debd0
mov ecx, esi
mov esi, dword ptr [esp + 040h]
mov edx, ecx
mov edi, eax
shr ecx, 2
mov dword ptr [ebp + 0ACh], eax
mov eax, dword ptr [esp + 03Ch]
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
lea ecx, [eax*4 + 4]
push ecx
push ebx
call near ptr sub_7debd0
mov edx, dword ptr [esp + 044h]
mov dword ptr [ebp + 0B0h], eax
add esp, 018h
xor ebx, ebx
mov dword ptr [eax + edx*4], 0
mov eax, edx
test eax, eax
jle short loc_7d208a
loc_7d203a:
mov esi, dword ptr [esp + 034h]
or ecx, 0FFFFFFFFh
xor eax, eax
mov edi, dword ptr [esi + ebx*4]
repne scasb
mov eax, dword ptr [esp + 014h]
not ecx
dec ecx
mov edi, ecx
inc edi
push edi
push eax
call near ptr sub_7debd0
mov ecx, dword ptr [ebp + 0B0h]
add esp, 8
mov dword ptr [ecx + ebx*4], eax
mov edx, dword ptr [ebp + 0B0h]
mov esi, dword ptr [esi + ebx*4]
mov ecx, edi
mov edi, dword ptr [edx + ebx*4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 02Ch]
and ecx, 3
inc ebx
cmp ebx, eax
rep movsb
jl short loc_7d203a
loc_7d208a:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 0B8h]
or ch, 4
or al, 080h
pop edi
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp + 0B8h], eax
pop esi
loc_7d20a3:
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

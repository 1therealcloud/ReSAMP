.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
extern sub_7debd0:near
public sub_7d2630
public loc_7d269b
public loc_7d26c1
public loc_7d26cf
.text segment byte public use32 'CODE'
sub_7d2630:
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je near ptr loc_7d26cf
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je near ptr loc_7d26cf
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 01Ch]
test esi, esi
je short loc_7d269b
push 0
push 02000h
push ebx
push edi
call near ptr sub_7d3010
push ebp
push edi
call near ptr sub_7debd0
mov dword ptr [ebx + 04Ch], eax
mov ecx, ebp
mov dword ptr [edi + 0188h], eax
mov edi, dword ptr [ebx + 04Ch]
mov eax, ecx
add esp, 018h
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 0B8h]
or ah, 020h
mov dword ptr [ebx + 0B8h], eax
loc_7d269b:
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_7d26c1
mov edx, dword ptr [eax]
lea ecx, [ebx + 050h]
test ebp, ebp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov ax, word ptr [eax + 8]
mov word ptr [ecx + 8], ax
jne short loc_7d26c1
mov ebp, 1
loc_7d26c1:
mov eax, dword ptr [ebx + 8]
mov word ptr [ebx + 016h], bp
or al, 010h
pop esi
mov dword ptr [ebx + 8], eax
pop ebp
loc_7d26cf:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LoadLibraryA@4:byte
extern aQuicktime:byte
extern sub_81dfc0:near
public sub_81de70
public loc_81dfaf
public loc_81dfb1
.text segment byte public use32 'CODE'
sub_81de70:
sub esp, 0208h
push ebx
mov ebx, dword ptr [esp + 0210h]
push ebp
push esi
push edi
mov edi, ebx
or ecx, 0FFFFFFFFh
xor eax, eax
xor esi, esi
push eax
repne scasb
not ecx
dec ecx
mov eax, 0104h
sub eax, ecx
lea ecx, [esp + 0118h]
push eax
push ecx
mov byte ptr [esp + 0120h], 0
call near ptr sub_81dfc0
add esp, 0Ch
test eax, eax
je near ptr loc_81dfaf
lea edi, [esp + 0114h]
or ecx, 0FFFFFFFFh
xor eax, eax
lea edx, [esp + 010h]
repne scasb
not ecx
sub edi, ecx
mov eax, ecx
mov esi, edi
mov edi, edx
lea edx, [esp + 010h]
shr ecx, 2
rep movsd
mov ecx, eax
xor eax, eax
and ecx, 3
rep movsb
mov edi, ebx
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebp, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebp
dec edi
shr ecx, 2
rep movsd
mov ecx, ebp
mov ebp, dword ptr ds:[__imp__LoadLibraryA@4]
and ecx, 3
lea eax, [esp + 010h]
rep movsb
push eax
call ebp
test eax, eax
jne near ptr loc_81dfb1
or ecx, 0FFFFFFFFh
lea edi, [esp + 0114h]
repne scasb
not ecx
sub edi, ecx
lea edx, [esp + 010h]
mov eax, ecx
mov esi, edi
mov edi, edx
lea edx, [esp + 010h]
shr ecx, 2
rep movsd
mov ecx, eax
xor eax, eax
and ecx, 3
rep movsb
mov edi, offset aQuicktime
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov edi, edx
mov edx, ecx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
lea edx, [esp + 010h]
and ecx, 3
rep movsb
mov edi, ebx
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov ebx, ecx
mov edi, edx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, ebx
dec edi
shr ecx, 2
rep movsd
mov ecx, ebx
lea eax, [esp + 010h]
and ecx, 3
push eax
rep movsb
call ebp
pop edi
pop esi
pop ebp
pop ebx
add esp, 0208h
ret
loc_81dfaf:
mov eax, esi
loc_81dfb1:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0208h
ret
db 090h,090h,090h,090h
.text ends
end

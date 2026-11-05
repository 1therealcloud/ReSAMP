.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public _RwStreamWriteReal
public loc_7ed3e5
public loc_7ed3f4
public loc_7ed43f
public loc_7ed451
.text segment byte public use32 'CODE'
_RwStreamWriteReal:
sub esp, 0100h
push ebx
push ebp
mov ebp, dword ptr [esp + 0114h]
push esi
test ebp, ebp
push edi
je short loc_7ed43f
loc_7ed3e5:
cmp ebp, 0100h
mov ebx, 0100h
jae short loc_7ed3f4
mov ebx, ebp
loc_7ed3f4:
mov esi, dword ptr [esp + 0118h]
mov ecx, ebx
mov eax, ecx
lea edi, [esp + 010h]
shr ecx, 2
rep movsd
mov edx, dword ptr [esp + 0114h]
mov ecx, eax
and ecx, 3
push ebx
rep movsb
lea ecx, [esp + 014h]
push ecx
push edx
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
je short loc_7ed451
mov ecx, dword ptr [esp + 0118h]
sub ebp, ebx
add ecx, ebx
test ebp, ebp
mov dword ptr [esp + 0118h], ecx
jne short loc_7ed3e5
loc_7ed43f:
mov eax, dword ptr [esp + 0114h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0100h
ret
loc_7ed451:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0100h
ret
db 090h,090h
.text ends
end

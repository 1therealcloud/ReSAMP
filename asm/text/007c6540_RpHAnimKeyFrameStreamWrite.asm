.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
public _RpHAnimKeyFrameStreamWrite
public loc_7c655c
public loc_7c659a
public loc_7c65a4
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameStreamWrite:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
mov eax, dword ptr [ebp + 4]
mov esi, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [esp + 014h], esi
jle short loc_7c659a
mov ebx, dword ptr [esp + 018h]
loc_7c655c:
lea eax, [esi + 4]
push 020h
push eax
push ebx
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je short loc_7c65a4
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 014h]
lea edx, [esp + 018h]
push 4
sub ecx, eax
push edx
push ebx
mov dword ptr [esp + 024h], ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7c65a4
mov eax, dword ptr [ebp + 4]
inc edi
add esi, 024h
cmp edi, eax
jl short loc_7c655c
loc_7c659a:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_7c65a4:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end

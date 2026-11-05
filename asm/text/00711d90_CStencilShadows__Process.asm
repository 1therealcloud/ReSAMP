.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStencilShadows__ListEntities:near
extern Camera:byte
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN4Fx_c12GetFxQualityEv:near
extern g_fx:byte
extern pointIn:byte
extern pointOut:byte
extern someShittyCrash_afterCarBlownUp:near
extern sub_70fae0:near
extern unk_c6a16c:byte
extern unk_c6a170:byte
extern unk_c6a898:byte
extern unk_c6a899:byte
public CStencilShadows__Process
public loc_711dad
public loc_711db0
public loc_711dca
public loc_711dcc
public loc_711e17
public loc_711e30
public loc_711e49
public loc_711e4a
public loc_711e51
.text segment byte public use32 'CODE'
CStencilShadows__Process:
mov ecx, offset g_fx
call near ptr _ZN4Fx_c12GetFxQualityEv
cmp eax, 1
jl short loc_711dad
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
cmp dword ptr [ecx + 014h], 020h
jge short loc_711db0
loc_711dad:
xor al, al
ret
loc_711db0:
mov al, byte ptr ds:[unk_c6a899]
inc al
test al, 7
push ebp
push edi
mov edi, dword ptr [esp + 0Ch]
mov byte ptr ds:[unk_c6a899], al
jne short loc_711dca
push 0
jmp short loc_711dcc
loc_711dca:
push 1
loc_711dcc:
push edi
call near ptr CStencilShadows__ListEntities
add esp, 8
push 0
push 06000h
call near ptr _ZN10CMemoryMgr6MallocEj
push 0
push 06000h
mov dword ptr ds:[unk_c6a170], eax
call near ptr _ZN10CMemoryMgr6MallocEj
push 0
push 06000h
mov dword ptr ds:[pointIn], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr ds:[pointOut], eax
mov eax, dword ptr ds:[unk_c6a16c]
add esp, 018h
xor ebp, ebp
test eax, eax
je short loc_711e51
push esi
loc_711e17:
movzx ecx, byte ptr [eax + 6]
dec ecx
mov esi, dword ptr [eax + 014h]
je short loc_711e30
dec ecx
jne short loc_711e4a
push edi
push eax
call near ptr sub_70fae0
add esp, 8
jmp short loc_711e4a
loc_711e30:
mov cl, byte ptr ds:[unk_c6a898]
mov edx, ebp
and edx, 3
db 03Ah,0D1h ; cmp dl, cl
jne short loc_711e49
push edi
push eax
call near ptr someShittyCrash_afterCarBlownUp
add esp, 8
loc_711e49:
inc ebp
loc_711e4a:
test esi, esi
mov eax, esi
jne short loc_711e17
pop esi
loc_711e51:
mov al, byte ptr ds:[unk_c6a898]
inc al
and al, 3
mov byte ptr ds:[unk_c6a898], al
mov eax, dword ptr ds:[unk_c6a170]
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
mov ecx, dword ptr ds:[pointIn]
push ecx
mov dword ptr ds:[unk_c6a170], 0
call near ptr _ZN10CMemoryMgr4FreeEPv
mov edx, dword ptr ds:[pointOut]
push edx
mov dword ptr ds:[pointIn], 0
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 0Ch
pop edi
mov dword ptr ds:[pointOut], 0
mov al, 1
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

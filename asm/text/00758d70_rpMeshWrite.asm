.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial:near
public __rpMeshWrite
public loc_758db3
public loc_758dc0
public loc_758dd1
public loc_758e01
public loc_758e32
public loc_758e3f
public loc_758e49
public loc_758e58
public loc_758e5e
public loc_758e6f
public loc_758e98
public loc_758e9c
public loc_758ea7
.text segment byte public use32 'CODE'
__rpMeshWrite:
sub esp, 0418h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0428h]
xor ecx, ecx
push edi
mov eax, dword ptr [esi]
mov cx, word ptr [esi + 4]
mov edx, dword ptr [esi + 8]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 0434h]
lea eax, [esp + 01Ch]
push 0Ch
push eax
push ecx
mov dword ptr [esp + 030h], edx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_758dc0
loc_758db3:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0418h
ret
loc_758dc0:
xor edi, edi
lea ebp, [esi + 010h]
mov di, word ptr [esi + 4]
test edi, edi
je near ptr loc_758ea7
loc_758dd1:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 0438h]
mov edx, dword ptr [ebp + 4]
dec edi
push eax
push ecx
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 01Ch], edx
call near ptr _Z32_rpMaterialListFindMaterialIndexPK14RpMaterialListPK10RpMaterial
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
jge short loc_758e01
mov dword ptr [esp + 018h], 0
loc_758e01:
mov eax, dword ptr [esp + 0434h]
lea edx, [esp + 014h]
push 8
push edx
push eax
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_758db3
mov ecx, dword ptr [esp + 0430h]
mov al, byte ptr [ecx]
cmp al, 8
jne short loc_758e32
test dword ptr [ecx + 8], 01000000h
je short loc_758e3f
loc_758e32:
cmp al, 7
jne short loc_758e9c
test dword ptr [ecx + 8], 01000000h
jne short loc_758e9c
loc_758e3f:
mov ebx, dword ptr [ebp + 4]
mov edi, dword ptr [ebp]
test ebx, ebx
jbe short loc_758e98
loc_758e49:
cmp ebx, 0100h
mov esi, ebx
jb short loc_758e58
mov esi, 0100h
loc_758e58:
xor eax, eax
test esi, esi
jbe short loc_758e6f
loc_758e5e:
xor ecx, ecx
mov cx, word ptr [edi]
add edi, 2
mov dword ptr [esp + eax*4 + 028h], ecx
inc eax
cmp eax, esi
jb short loc_758e5e
loc_758e6f:
mov ecx, dword ptr [esp + 0434h]
lea edx, [esi*4]
lea eax, [esp + 028h]
push edx
push eax
push ecx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je near ptr loc_758db3
sub ebx, esi
jne short loc_758e49
loc_758e98:
mov edi, dword ptr [esp + 010h]
loc_758e9c:
add ebp, 0Ch
test edi, edi
jne near ptr loc_758dd1
loc_758ea7:
mov eax, dword ptr [esp + 0434h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0418h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

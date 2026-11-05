.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _Znaj:near
public _ZN9CKeyArray4LoadEjiPjh
public loc_69f4c0
public loc_69f4dc
public loc_69f4f4
public loc_69f4fd
.text segment byte public use32 'CODE'
_ZN9CKeyArray4LoadEjiPjh:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov eax, ebp
shr eax, 3
mov edi, ecx
mov dword ptr [edi + 4], eax
shl eax, 3
push eax
call near ptr _Znaj
add esp, 4
xor esi, esi
test ebp, ebp
mov dword ptr [edi], eax
jbe short loc_69f4f4
mov ebx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov edi, edi
loc_69f4c0:
mov cl, byte ptr [esp + 020h]
test cl, cl
jne short loc_69f4dc
mov edx, dword ptr [esp + 018h]
push 1
lea ecx, [esp + 018h]
push ecx
push edx
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
loc_69f4dc:
cmp eax, 1
jne short loc_69f4fd
mov ecx, dword ptr [edi]
mov dl, byte ptr [esp + 014h]
mov byte ptr [esi + ecx*1], dl
mov ecx, dword ptr [ebx]
inc ecx
inc esi
cmp esi, ebp
mov dword ptr [ebx], ecx
jb short loc_69f4c0
loc_69f4f4:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 010h
loc_69f4fd:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

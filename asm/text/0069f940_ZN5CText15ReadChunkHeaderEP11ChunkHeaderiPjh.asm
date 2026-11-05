.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
public _ZN5CText15ReadChunkHeaderEP11ChunkHeaderiPjh
public loc_69f956
public loc_69f96e
public loc_69f992
.text segment byte public use32 'CODE'
_ZN5CText15ReadChunkHeaderEP11ChunkHeaderiPjh:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
xor esi, esi
loc_69f956:
mov cl, byte ptr [esp + 020h]
test cl, cl
jne short loc_69f96e
push 1
lea eax, [esp + 020h]
push eax
push ebx
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
loc_69f96e:
cmp eax, 1
jne short loc_69f992
mov dl, byte ptr [esp + 01Ch]
movzx ecx, si
mov byte ptr [ecx + ebp*1], dl
mov ecx, dword ptr [edi]
inc ecx
inc esi
cmp si, 8
mov dword ptr [edi], ecx
jb short loc_69f956
pop edi
pop esi
pop ebp
mov al, al
pop ebx
ret 010h
loc_69f992:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end

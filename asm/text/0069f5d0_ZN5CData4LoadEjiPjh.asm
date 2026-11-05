.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _Znaj:near
public _ZN5CData4LoadEjiPjh
public loc_69f5f6
public loc_69f612
public loc_69f62a
public loc_69f633
.text segment byte public use32 'CODE'
_ZN5CData4LoadEjiPjh:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
push ebp
mov dword ptr [edi + 4], ebp
call near ptr _Znaj
add esp, 4
xor esi, esi
test ebp, ebp
mov dword ptr [edi], eax
jbe short loc_69f62a
mov ebx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
loc_69f5f6:
mov cl, byte ptr [esp + 020h]
test cl, cl
jne short loc_69f612
mov ecx, dword ptr [esp + 018h]
push 1
lea eax, [esp + 018h]
push eax
push ecx
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
loc_69f612:
cmp eax, 1
jne short loc_69f633
mov edx, dword ptr [edi]
mov cl, byte ptr [esp + 014h]
mov byte ptr [esi + edx*1], cl
mov ecx, dword ptr [ebx]
inc ecx
inc esi
cmp esi, ebp
mov dword ptr [ebx], ecx
jb short loc_69f5f6
loc_69f62a:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 010h
loc_69f633:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 010h
db 090h,090h,090h,090h
.text ends
end

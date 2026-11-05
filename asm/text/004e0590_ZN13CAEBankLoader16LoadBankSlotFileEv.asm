.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdlPv:near
extern _Znwj:near
extern aAudioConfigBan:byte
extern mode:byte
extern sub_4dfba0:near
public _ZN13CAEBankLoader16LoadBankSlotFileEv
public loc_4e05b1
public loc_4e05c3
public loc_4e05d3
public loc_4e062a
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader16LoadBankSlotFileEv:
push esi
push edi
push offset mode
push offset aAudioConfigBan
mov esi, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 8
test edi, edi
jg short loc_4e05b1
pop edi
xor al, al
pop esi
ret
loc_4e05b1:
push ebx
push ebp
push edi
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov ebp, eax
add esp, 4
cmp ebp, 2
ja short loc_4e05d3
loc_4e05c3:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop ebp
pop ebx
pop edi
xor al, al
pop esi
ret
loc_4e05d3:
push 2
lea ebx, [esi + 0Ch]
push ebx
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
movsx eax, word ptr [ebx]
imul eax, eax, 012D4h
push eax
call near ptr _Znwj
add esp, 010h
test eax, eax
mov dword ptr [esi], eax
je short loc_4e05c3
lea ecx, [ebp - 2]
push ecx
push eax
push edi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
add ebp, -2
cmp ebp, eax
push edi
je short loc_4e062a
call near ptr _ZN8CFileMgr9CloseFileEi
mov edx, dword ptr [esi]
push edx
call near ptr _ZdlPv
add esp, 8
pop ebp
pop ebx
pop edi
mov dword ptr [esi], 0
xor al, al
pop esi
ret
loc_4e062a:
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
mov ecx, esi
call near ptr sub_4dfba0
movsx eax, word ptr [ebx]
mov ecx, dword ptr [esi]
imul eax, eax, 012D4h
mov edx, dword ptr [eax + ecx*1 - 012D4h]
add eax, ecx
mov eax, dword ptr [eax - 012D0h]
add eax, edx
push 0
push eax
mov dword ptr [esi + 018h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
pop ebp
pop ebx
mov dword ptr [esi + 01Ch], eax
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h
.text ends
end

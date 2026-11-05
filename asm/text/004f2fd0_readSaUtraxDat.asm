.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aSaUtrax_dat:byte
extern gta_empty_string:byte
extern mode:byte
public _readSaUtraxDat
public loc_4f3000
public loc_4f301f
.text segment byte public use32 'CODE'
_readSaUtraxDat:
push ebx
push edi
mov ebx, ecx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset mode
push offset aSaUtrax_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset gta_empty_string
mov edi, eax
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 0Ch
test edi, edi
jg short loc_4f3000
pop edi
xor al, al
pop ebx
ret
loc_4f3000:
push esi
push edi
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov esi, eax
add esp, 4
test esi, esi
jne short loc_4f301f
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop edi
xor al, al
pop ebx
ret
loc_4f301f:
mov eax, 0AAAAAAABh
mul esi
shr edx, 3
push 0
push esi
mov word ptr [ebx + 6], dx
call near ptr _ZN10CMemoryMgr6MallocEj
push esi
push eax
push edi
mov dword ptr [ebx], eax
call near ptr _ZN8CFileMgr4ReadEiPci
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 018h
pop esi
pop edi
mov al, 1
pop ebx
ret
db 090h,090h
.text ends
end

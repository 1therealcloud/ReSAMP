.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdlPv:near
extern _Znwj:near
extern aAudioConfigB_0:byte
extern mode:byte
public _ZN13CAEBankLoader18LoadBankLookupFileEv
public loc_4dfbf1
public loc_4dfc10
public loc_4dfc5e
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader18LoadBankLookupFileEv:
push ebx
push edi
push offset mode
push offset aAudioConfigB_0
mov ebx, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 8
test edi, edi
jg short loc_4dfbf1
pop edi
xor al, al
pop ebx
ret
loc_4dfbf1:
push esi
push edi
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov esi, eax
add esp, 4
test esi, esi
ja short loc_4dfc10
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop edi
xor al, al
pop ebx
ret
loc_4dfc10:
mov eax, 0AAAAAAABh
mul esi
shr edx, 3
movsx eax, dx
lea eax, [eax + eax*2]
shl eax, 2
push eax
mov word ptr [ebx + 0Eh], dx
call near ptr _Znwj
push esi
push eax
push edi
mov dword ptr [ebx + 4], eax
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 010h
cmp esi, eax
je short loc_4dfc5e
mov ecx, dword ptr [ebx + 4]
push ecx
call near ptr _ZdlPv
push edi
mov dword ptr [ebx + 4], 0
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 8
pop esi
pop edi
xor al, al
pop ebx
ret
loc_4dfc5e:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop edi
mov al, 1
pop ebx
ret
db 090h,090h,090h
.text ends
end

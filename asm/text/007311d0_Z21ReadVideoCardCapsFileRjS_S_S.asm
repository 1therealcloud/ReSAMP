.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataCaps_dat:byte
extern mode:byte
public _Z21ReadVideoCardCapsFileRjS_S_S_
public loc_731246
.text segment byte public use32 'CODE'
_Z21ReadVideoCardCapsFileRjS_S_S_:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov dword ptr [edi], 0FFFFFFFFh
mov dword ptr [ebx], 0FFFFFFFFh
push offset mode
mov dword ptr [ebp], 0FFFFFFFFh
push offset aDataCaps_dat
mov dword ptr [eax], 0FFFFFFFFh
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 8
test esi, esi
je short loc_731246
push 4
push edi
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
push ebx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push 4
push ebp
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
mov ecx, dword ptr [esp + 044h]
push 4
push ecx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 034h
loc_731246:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end

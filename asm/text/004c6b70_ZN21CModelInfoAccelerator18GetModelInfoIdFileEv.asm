.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _Znwj:near
extern mode:byte
public _ZN21CModelInfoAccelerator18GetModelInfoIdFileEv
public loc_4c6bc5
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator18GetModelInfoIdFileEv:
push ebx
push esi
push edi
mov esi, ecx
lea eax, [esi + 6]
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
test ebx, ebx
setg cl
push 0A08Ch
mov byte ptr [esi + 01Bh], cl
call near ptr _Znwj
mov edi, eax
xor eax, eax
mov ecx, 02823h
mov dword ptr [esi], edi
rep stosd
mov al, byte ptr [esi + 01Bh]
add esp, 0Ch
test al, al
je short loc_4c6bc5
mov edx, dword ptr [esi]
push 0A08Ch
push edx
push ebx
call near ptr _ZN8CFileMgr4ReadEiPci
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 010h
loc_4c6bc5:
mov al, byte ptr [esi + 01Bh]
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end

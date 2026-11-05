.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr18OpenFileForWritingEPKc:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdlPv:near
public _ZN21CModelInfoAccelerator14EndOfLoadPhaseEv
public loc_4c6c04
public loc_4c6c05
.text segment byte public use32 'CODE'
_ZN21CModelInfoAccelerator14EndOfLoadPhaseEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 01Bh]
test al, al
jne short loc_4c6c05
lea eax, [esi + 6]
push edi
push eax
call near ptr _ZN8CFileMgr18OpenFileForWritingEPKc
mov edi, eax
add esp, 4
test edi, edi
jle short loc_4c6c04
mov ecx, dword ptr [esi]
push 0A08Ch
push ecx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 010h
loc_4c6c04:
pop edi
loc_4c6c05:
mov edx, dword ptr [esi]
push edx
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

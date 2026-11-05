.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13LoadingScreenPKcS0_S0_:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aGrandtheftauto:byte
extern aInvalidVersion:byte
extern aModelsCollPeds:byte
extern mode:byte
extern strncmp:near
extern strncpy:near
extern unk_b72c28:byte
public _Z15ValidateVersionv
public loc_5ba090
public loc_5ba0be
public loc_5ba0fa
public loc_5ba110
.text segment byte public use32 'CODE'
_Z15ValidateVersionv:
sub esp, 080h
push ebx
push edi
push offset mode
push offset aModelsCollPeds
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
add esp, 8
xor edi, edi
cmp ebx, -1
je short loc_5ba0fa
push edi
push 064h
push ebx
call near ptr _ZN8CFileMgr4SeekEiii
add esp, 0Ch
push esi
loc_5ba090:
push 1
lea esi, [esp + edi*1 + 010h]
push esi
push ebx
call near ptr _ZN8CFileMgr4ReadEiPci
mov al, byte ptr [esi]
add esp, 0Ch
add al, 0E9h
mov byte ptr [esi], al
je short loc_5ba0be
push 1
push 063h
push ebx
inc edi
call near ptr _ZN8CFileMgr4SeekEiii
add esp, 0Ch
cmp edi, 080h
jl short loc_5ba090
loc_5ba0be:
push 0Fh
lea eax, [esp + 010h]
push offset aGrandtheftauto
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
pop esi
jne short loc_5ba0fa
push 040h
lea ecx, [esp + 01Bh]
push ecx
push offset unk_b72c28
call near ptr strncpy
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 010h
pop edi
pop ebx
add esp, 080h
ret
loc_5ba0fa:
push 0
push 0
push offset aInvalidVersion
call near ptr _Z13LoadingScreenPKcS0_S0_
add esp, 0Ch
jmp short loc_5ba110
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ba110:
jmp short loc_5ba110
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

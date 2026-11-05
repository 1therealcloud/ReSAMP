.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay7BuffersE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr18OpenFileForWritingEPKc:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aReplay_rep:byte
extern buf:byte
extern gta_empty_string:byte
extern unk_97fb7c:byte
public _ZN7CReplay14SaveReplayToHDEv
public loc_45c373
public loc_45c381
public loc_45c391
public loc_45c3a0
public loc_45c3b2
public loc_45c3bc
public loc_45c3e2
public loc_45c3f0
public loc_45c417
public loc_45c422
.text segment byte public use32 'CODE'
_ZN7CReplay14SaveReplayToHDEv:
push edi
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset aReplay_rep
call near ptr _ZN8CFileMgr18OpenFileForWritingEPKc
mov edi, eax
add esp, 4
test edi, edi
jl near ptr loc_45c422
push ebx
push esi
push 8
push offset buf
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
xor eax, eax
mov bl, 2
loc_45c373:
cmp byte ptr [eax + unk_97fb7c], bl
je short loc_45c381
inc eax
cmp eax, 8
jl short loc_45c373
loc_45c381:
lea esi, [eax + 1]
and esi, 080000007h
jns short loc_45c391
dec esi
or esi, 0FFFFFFF8h
inc esi
loc_45c391:
mov al, byte ptr [esi + unk_97fb7c]
db 03Ah,0C3h ; cmp al, bl
je short loc_45c3bc
jmp short loc_45c3a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_45c3a0:
cmp al, 1
je short loc_45c3bc
inc esi
and esi, 080000007h
jns short loc_45c3b2
dec esi
or esi, 0FFFFFFF8h
inc esi
loc_45c3b2:
mov al, byte ptr [esi + unk_97fb7c]
db 03Ah,0C3h ; cmp al, bl
jne short loc_45c3a0
loc_45c3bc:
mov eax, esi
imul eax, eax, 0186A0h
push 0186A0h
add eax, offset _ZN7CReplay7BuffersE
push eax
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
mov al, byte ptr [esi + unk_97fb7c]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
je short loc_45c417
loc_45c3e2:
inc esi
and esi, 080000007h
jns short loc_45c3f0
dec esi
or esi, 0FFFFFFF8h
inc esi
loc_45c3f0:
mov ecx, esi
imul ecx, ecx, 0186A0h
push 0186A0h
add ecx, offset _ZN7CReplay7BuffersE
push ecx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
mov al, byte ptr [esi + unk_97fb7c]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
jne short loc_45c3e2
loc_45c417:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebx
loc_45c422:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

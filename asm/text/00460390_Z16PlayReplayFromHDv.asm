.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay15TriggerPlaybackEhfffb:near
extern _ZN7CReplay19bAllowLookAroundCamE:byte
extern _ZN7CReplay20bPlayingBackFromFileE:byte
extern _ZN7CReplay29StreamAllNecessaryCarsAndPedsEv:near
extern _ZN7CReplay7BuffersE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aReplay_rep:byte
extern buf:byte
extern gString:byte
extern gta_empty_string:byte
extern mode:byte
extern strncmp:near
extern unk_97fb7c:byte
public _Z16PlayReplayFromHDv
public loc_4603ec
public loc_460410
public loc_460430
public loc_460456
public loc_46048c
.text segment byte public use32 'CODE'
_Z16PlayReplayFromHDv:
push ebp
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset mode
push offset aReplay_rep
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
add esp, 8
test ebp, ebp
je near ptr loc_46048c
push 8
push offset gString
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
push 8
push offset buf
push offset gString
call near ptr strncmp
add esp, 018h
test eax, eax
je short loc_4603ec
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 8
pop ebp
ret
loc_4603ec:
push ebx
push esi
push edi
push 0186A0h
push offset _ZN7CReplay7BuffersE
push ebp
xor esi, esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
test eax, eax
mov bl, 1
je short loc_460430
mov edi, offset _ZN7CReplay7BuffersE
nop
loc_460410:
push 0186A0h
add edi, 0186A0h
push edi
mov byte ptr [esi + unk_97fb7c], bl
push ebp
inc esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
test eax, eax
jne short loc_460410
loc_460430:
cmp esi, 8
lea edi, [esi + unk_97fb7c]
mov byte ptr [edi - 1], 2
jge short loc_460456
mov ecx, 8
sub ecx, esi
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_460456:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
push 0
push 0
push 0
push 0
push 0
call near ptr _ZN7CReplay15TriggerPlaybackEhfffb
add esp, 01Ch
mov byte ptr ds:[_ZN7CReplay20bPlayingBackFromFileE], bl
mov byte ptr ds:[_ZN7CReplay19bAllowLookAroundCamE], bl
call near ptr _ZN7CReplay29StreamAllNecessaryCarsAndPedsEv
pop edi
pop esi
pop ebx
loc_46048c:
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop ebp
ret
db 090h,090h,090h,090h,090h
.text ends
end

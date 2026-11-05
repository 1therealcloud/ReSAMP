.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj:near
extern unk_97fb64:byte
public _ZN7CReplay17FastForwardToTimeEj
public loc_460362
public loc_460383
public loc_460388
.text segment byte public use32 'CODE'
_ZN7CReplay17FastForwardToTimeEj:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
test esi, esi
mov dword ptr [esp + 4], 0
jbe short loc_460383
loc_460362:
lea eax, [esp + 4]
push eax
push 03F800000h
push offset unk_97fb64
call near ptr _ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj
add esp, 0Ch
test al, al
jne short loc_460388
cmp dword ptr [esp + 4], esi
jb short loc_460362
loc_460383:
mov al, 1
pop esi
pop ecx
ret
loc_460388:
xor al, al
pop esi
pop ecx
ret
db 090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted17UpdateWantedLevelEv:near
extern _ZN7CWanted18MaximumWantedLevelE:byte
extern unk_969171:byte
public _ZN7CWanted14SetWantedLevelEi
public loc_56248d
public loc_562495
public loc_5624ad
public loc_5624bc
public loc_5624cb
public loc_5624da
public loc_5624e9
public loc_5624f8
public loc_562507
public loc_56250d
public loc_562513
public loc_562518
.text segment byte public use32 'CODE'
_ZN7CWanted14SetWantedLevelEi:
mov al, byte ptr ds:[unk_969171]
test al, al
db 0Fh,085h,096h,00h,00h,00h ; jne 0x562513
mov eax, dword ptr ds:[_ZN7CWanted18MaximumWantedLevelE]
push esi
mov esi, dword ptr [esp + 8]
cmp esi, eax
jle short loc_56248d
mov esi, eax
loc_56248d:
lea eax, [ecx + 034h]
mov edx, 010h
loc_562495:
mov dword ptr [eax], 0
add eax, 01Ch
dec edx
jne short loc_562495
cmp esi, 6
db 077h,067h ; ja 0x56250d
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x562518]
dd offset loc_562518
loc_5624ad:
mov dword ptr [ecx], 046h
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_5624bc:
mov dword ptr [ecx], 0C8h
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_5624cb:
mov dword ptr [ecx], 023Ah
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_5624da:
mov dword ptr [ecx], 04C4h
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_5624e9:
mov dword ptr [ecx], 0974h
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_5624f8:
mov dword ptr [ecx], 0120Ch
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
ret 4
loc_562507:
mov dword ptr [ecx], 0
loc_56250d:
call near ptr _ZN7CWanted17UpdateWantedLevelEv
pop esi
loc_562513:
ret 4
mov edi, edi
loc_562518:
dd offset loc_562507
dd offset loc_5624ad
dd offset loc_5624bc
dd offset loc_5624cb
dd offset loc_5624da
dd offset loc_5624e9
dd offset loc_5624f8
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end

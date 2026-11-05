.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern unk_8e32e0:byte
extern unk_8e32e4:byte
public __dosmaperr
public loc_82b1a2
public loc_82b1c9
public loc_82b1da
public loc_82b1f8
.text segment byte public use32 'CODE'
__dosmaperr:
push esi
call near ptr __getptd
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 0Ch], ecx
xor esi, esi
loc_82b1a2:
cmp ecx, dword ptr [esi*8 + unk_8e32e0]
je short loc_82b1c9
inc esi
cmp esi, 02Dh
jb short loc_82b1a2
cmp ecx, 013h
jb short loc_82b1da
cmp ecx, 024h
ja short loc_82b1da
call near ptr __getptd
mov dword ptr [eax + 8], 0Dh
pop esi
ret
loc_82b1c9:
call near ptr __getptd
mov ecx, dword ptr [esi*8 + unk_8e32e4]
mov dword ptr [eax + 8], ecx
pop esi
ret
loc_82b1da:
cmp ecx, 0BCh
jb short loc_82b1f8
cmp ecx, 0CAh
ja short loc_82b1f8
call near ptr __getptd
mov dword ptr [eax + 8], 8
pop esi
ret
loc_82b1f8:
call near ptr __getptd
mov dword ptr [eax + 8], 016h
pop esi
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fAircraftMaxHeight:byte
extern unk_85862c:byte
extern unk_858970:byte
extern unk_858b34:byte
extern unk_85a5b8:byte
extern unk_863fb4:byte
extern unk_b79480:byte
public _ZN6CStats27FindMaxNumberOfGroupMembersEv
public loc_559a6f
public loc_559a87
public loc_559a9f
public loc_559ab7
public loc_559acf
public loc_559aea
.text segment byte public use32 'CODE'
_ZN6CStats27FindMaxNumberOfGroupMembersEv:
push ecx
mov eax, dword ptr ds:[unk_b79480]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 5
jp short loc_559a6f
xor eax, eax
pop ecx
ret
loc_559a6f:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 5
jp short loc_559a87
mov eax, 2
pop ecx
ret
loc_559a87:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858970]
fnstsw ax
test ah, 5
jp short loc_559a9f
mov eax, 3
pop ecx
ret
loc_559a9f:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_85a5b8]
fnstsw ax
test ah, 5
jp short loc_559ab7
mov eax, 4
pop ecx
ret
loc_559ab7:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_863fb4]
fnstsw ax
test ah, 5
jp short loc_559acf
mov eax, 5
pop ecx
ret
loc_559acf:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fAircraftMaxHeight]
fnstsw ax
test ah, 5
mov eax, 6
jnp short loc_559aea
mov eax, 7
loc_559aea:
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end

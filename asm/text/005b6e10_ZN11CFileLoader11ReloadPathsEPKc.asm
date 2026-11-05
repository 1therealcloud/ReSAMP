.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN11CFileLoader15LoadCarPathNodeEPKciib:near
extern _ZN11CFileLoader15LoadPedPathNodeEPKcii:near
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CPathFind23AllocatePathFindInfoMemEv:near
extern aDDS_0:byte
extern aR:byte
extern sscanf:near
public _ZN11CFileLoader11ReloadPathsEPKc
public loc_5b6e42
public loc_5b6e91
public loc_5b6ea6
public loc_5b6ed5
public loc_5b6eea
public loc_5b6ef3
public loc_5b6efa
public loc_5b6f05
public loc_5b6f0e
public loc_5b6f20
.text segment byte public use32 'CODE'
_ZN11CFileLoader11ReloadPathsEPKc:
mov eax, dword ptr [esp + 4]
sub esp, 05Ch
push ebx
push ebp
push esi
push offset aR
push eax
xor ebp, ebp
or esi, 0FFFFFFFFh
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_5b6f20
push edi
mov edi, dword ptr [esp + 014h]
loc_5b6e42:
mov cl, byte ptr [eax]
test cl, cl
je near ptr loc_5b6f0e
cmp cl, 023h
je near ptr loc_5b6f0e
test ebp, ebp
jne short loc_5b6e91
cmp cl, 070h
jne near ptr loc_5b6f0e
cmp byte ptr [eax + 1], 061h
jne near ptr loc_5b6f0e
cmp byte ptr [eax + 2], 074h
jne near ptr loc_5b6f0e
cmp byte ptr [eax + 3], 068h
jne near ptr loc_5b6f0e
mov ecx, offset ThePaths
mov ebp, 1
call near ptr _ZN9CPathFind23AllocatePathFindInfoMemEv
jmp short loc_5b6f0e
loc_5b6e91:
cmp cl, 065h
jne short loc_5b6ea6
cmp byte ptr [eax + 1], 06Eh
jne short loc_5b6ea6
cmp byte ptr [eax + 2], 064h
jne short loc_5b6ea6
xor ebp, ebp
jmp short loc_5b6f0e
loc_5b6ea6:
mov ecx, ebp
dec ecx
jne short loc_5b6f0e
cmp esi, -1
jne short loc_5b6ed5
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 014h]
push edx
lea ecx, [esp + 01Ch]
push ecx
push offset aDDS_0
push eax
call near ptr sscanf
mov edi, dword ptr [esp + 024h]
add esp, 014h
xor esi, esi
jmp short loc_5b6f0e
loc_5b6ed5:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
jne short loc_5b6eea
push esi
push edi
push eax
call near ptr _ZN11CFileLoader15LoadPedPathNodeEPKcii
add esp, 0Ch
jmp short loc_5b6f05
loc_5b6eea:
cmp ecx, 1
jne short loc_5b6ef3
push 0
jmp short loc_5b6efa
loc_5b6ef3:
cmp ecx, 2
jne short loc_5b6f05
push 1
loc_5b6efa:
push esi
push edi
push eax
call near ptr _ZN11CFileLoader15LoadCarPathNodeEPKciib
add esp, 010h
loc_5b6f05:
inc esi
cmp esi, 0Ch
jne short loc_5b6f0e
or esi, 0FFFFFFFFh
loc_5b6f0e:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5b6e42
pop edi
loc_5b6f20:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret
.text ends
end

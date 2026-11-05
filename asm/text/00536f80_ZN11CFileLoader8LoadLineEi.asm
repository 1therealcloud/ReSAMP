.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _readLineBuffer:byte
public _ZN11CFileLoader8LoadLineEi
public loc_536fa1
public loc_536fb0
public loc_536fbc
public loc_536fbf
public loc_536fcc
public loc_536fd0
public loc_536fdc
.text segment byte public use32 'CODE'
_ZN11CFileLoader8LoadLineEi:
mov eax, dword ptr [esp + 4]
push esi
push 0200h
mov esi, offset _readLineBuffer
push esi
push eax
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne short loc_536fa1
xor eax, eax
pop esi
ret
loc_536fa1:
mov al, byte ptr ds:[_readLineBuffer]
test al, al
je short loc_536fcc
mov eax, offset _readLineBuffer
nop
loc_536fb0:
mov cl, byte ptr [eax]
cmp cl, 020h
jb short loc_536fbc
cmp cl, 02Ch
jne short loc_536fbf
loc_536fbc:
mov byte ptr [eax], 020h
loc_536fbf:
mov cl, byte ptr [eax + 1]
inc eax
test cl, cl
jne short loc_536fb0
mov al, byte ptr ds:[_readLineBuffer]
loc_536fcc:
cmp al, 020h
ja short loc_536fdc
loc_536fd0:
test al, al
je short loc_536fdc
mov al, byte ptr [esi + 1]
inc esi
cmp al, 020h
jbe short loc_536fd0
loc_536fdc:
mov eax, esi
pop esi
ret
.text ends
end

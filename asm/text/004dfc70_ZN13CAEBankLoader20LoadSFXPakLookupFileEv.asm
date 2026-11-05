.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamOpenPKcb:near
extern _ZN8CFileMgr12GetTotalSizeEi:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdlPv:near
extern _Znwj:near
extern aAudioConfigPak:byte
extern aAudioSfx:byte
extern mode:byte
extern unk_85f138:byte
extern unk_85f13c:byte
extern unk_85f13e:byte
public _ZN13CAEBankLoader20LoadSFXPakLookupFileEv
public loc_4dfc9d
public loc_4dfcc4
public loc_4dfd18
public loc_4dfd40
public loc_4dfd71
public loc_4dfd80
public loc_4dfdbf
.text segment byte public use32 'CODE'
_ZN13CAEBankLoader20LoadSFXPakLookupFileEv:
sub esp, 084h
push ebp
push edi
push offset mode
push offset aAudioConfigPak
mov ebp, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 8
test edi, edi
jg short loc_4dfc9d
pop edi
xor al, al
pop ebp
add esp, 084h
ret
loc_4dfc9d:
push ebx
push esi
push edi
call near ptr _ZN8CFileMgr12GetTotalSizeEi
mov esi, eax
add esp, 4
test esi, esi
ja short loc_4dfcc4
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebx
pop edi
xor al, al
pop ebp
add esp, 084h
ret
loc_4dfcc4:
mov eax, 04EC4EC4Fh
mul esi
shr edx, 4
movsx eax, dx
imul eax, eax, 034h
push eax
mov word ptr [ebp + 010h], dx
call near ptr _Znwj
push esi
push eax
push edi
mov dword ptr [ebp + 8], eax
call near ptr _ZN8CFileMgr4ReadEiPci
push edi
mov ebx, eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 014h
cmp esi, ebx
je short loc_4dfd18
mov ecx, dword ptr [ebp + 8]
push ecx
call near ptr _ZdlPv
add esp, 4
pop esi
pop ebx
pop edi
mov dword ptr [ebp + 8], 0
xor al, al
pop ebp
add esp, 084h
ret
loc_4dfd18:
movsx edx, word ptr [ebp + 010h]
shl edx, 2
push edx
call near ptr _Znwj
xor ebx, ebx
add esp, 4
cmp word ptr [ebp + 010h], bx
mov dword ptr [ebp + 020h], eax
jle near ptr loc_4dfdbf
mov dword ptr [esp + 010h], ebx
jmp short loc_4dfd40
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4dfd40:
mov eax, dword ptr ds:[aAudioSfx]
mov ecx, dword ptr ds:[unk_85f138]
mov dx, word ptr ds:[unk_85f13c]
mov dword ptr [esp + 014h], eax
mov al, byte ptr ds:[unk_85f13e]
mov byte ptr [esp + 01Eh], al
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 018h], ecx
add eax, dword ptr [esp + 010h]
mov word ptr [esp + 01Ch], dx
mov esi, eax
loc_4dfd71:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4dfd71
lea edi, [esp + 014h]
sub eax, esi
dec edi
nop
loc_4dfd80:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_4dfd80
mov ecx, eax
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
lea ecx, [esp + 014h]
push 0
push ecx
call near ptr _Z12CdStreamOpenPKcb
mov edx, dword ptr [ebp + 020h]
mov dword ptr [edx + ebx*4], eax
mov edx, dword ptr [esp + 018h]
movsx eax, word ptr [ebp + 010h]
add esp, 8
inc ebx
add edx, 034h
cmp ebx, eax
mov dword ptr [esp + 010h], edx
jl short loc_4dfd40
loc_4dfdbf:
mov ecx, dword ptr [ebp + 8]
push ecx
call near ptr _ZdlPv
add esp, 4
pop esi
pop ebx
pop edi
mov dword ptr [ebp + 8], 0
mov al, 1
pop ebp
add esp, 084h
ret
db 090h
.text ends
end

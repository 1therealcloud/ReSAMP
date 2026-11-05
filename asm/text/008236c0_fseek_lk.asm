.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern __flush:near
extern __ftell_lk:near
extern __lseek:near
public __fseek_lk
public loc_8236df
public loc_8236f7
public loc_82370d
public loc_823721
public loc_82373e
public loc_82374c
.text segment byte public use32 'CODE'
__fseek_lk:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0Ch]
test al, 083h
push edi
je short loc_82373e
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_8236df
cmp edi, 1
je short loc_8236df
cmp edi, 2
jne short loc_82373e
loc_8236df:
and eax, 0FFFFFFEFh
cmp edi, 1
mov dword ptr [esi + 0Ch], eax
jne short loc_8236f7
push esi
call near ptr __ftell_lk
add dword ptr [esp + 014h], eax
pop ecx
xor edi, edi
loc_8236f7:
push esi
call near ptr __flush
mov eax, dword ptr [esi + 0Ch]
test al, al
pop ecx
jns short loc_82370d
and eax, 0FFFFFFFCh
mov dword ptr [esi + 0Ch], eax
jmp short loc_823721
loc_82370d:
test al, 1
je short loc_823721
test al, 8
je short loc_823721
test ah, 4
jne short loc_823721
mov dword ptr [esi + 018h], 0200h
loc_823721:
push edi
push dword ptr [esp + 014h]
push dword ptr [esi + 010h]
call near ptr __lseek
xor ecx, ecx
add esp, 0Ch
cmp eax, -1
setne cl
dec ecx
mov eax, ecx
jmp short loc_82374c
loc_82373e:
call near ptr __errno
mov dword ptr [eax], 016h
or eax, 0FFFFFFFFh
loc_82374c:
pop edi
pop esi
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __mbsnbicoll:near
extern unk_c9ac28:byte
public _findenv
public loc_834f1d
public loc_834f3c
public loc_834f3f
public loc_834f54
.text segment byte public use32 'CODE'
_findenv:
push esi
mov esi, dword ptr ds:[unk_c9ac28]
jmp short loc_834f3f
loc_834f1d:
push edi
push eax
push dword ptr [esp + 010h]
call near ptr __mbsnbicoll
add esp, 0Ch
test eax, eax
jne short loc_834f3c
mov eax, dword ptr [esi]
mov al, byte ptr [edi + eax*1]
cmp al, 03Dh
je short loc_834f54
test al, al
je short loc_834f54
loc_834f3c:
add esi, 4
loc_834f3f:
mov eax, dword ptr [esi]
test eax, eax
jne short loc_834f1d
mov eax, esi
sub eax, dword ptr ds:[unk_c9ac28]
pop esi
sar eax, 2
neg eax
ret
loc_834f54:
mov eax, esi
sub eax, dword ptr ds:[unk_c9ac28]
pop esi
sar eax, 2
ret
.text ends
end

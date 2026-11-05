.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_870be8:byte
public sub_692390
public loc_6923ac
public loc_6923e9
.text segment byte public use32 'CODE'
sub_692390:
push esi
mov esi, ecx
mov al, byte ptr [esi + 01Ah]
test al, al
je short loc_6923ac
mov eax, dword ptr [esp + 8]
or dword ptr [eax + 046Ch], 04000000h
mov byte ptr [esi + 01Ah], 0
loc_6923ac:
cmp word ptr [esi + 0Eh], -1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], eax
jle short loc_6923e9
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_870be8]
call near ptr __ftol2
mov ecx, 03E8h
sub ecx, eax
mov word ptr [esi + 0Eh], cx
loc_6923e9:
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end

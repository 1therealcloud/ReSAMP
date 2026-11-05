.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern unk_859000:byte
extern unk_8722e8:byte
public _ZN13CCarGenerator5SetupEffffisshhhtthh
public loc_6f2eb8
public loc_6f2ebb
public loc_6f2ecb
public loc_6f2ece
.text segment byte public use32 'CODE'
_ZN13CCarGenerator5SetupEffffisshhhtthh:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_859000]
mov esi, ecx
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 4], ax
call near ptr __ftol2
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 6], ax
call near ptr __ftol2
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8722e8]
mov word ptr [esi + 8], ax
call near ptr __ftol2
mov byte ptr [esi + 0Ah], al
mov ax, word ptr [esp + 018h]
mov word ptr [esi], ax
mov ax, word ptr [esp + 01Ch]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov cl, 0FFh
je short loc_6f2eb8
mov byte ptr [esi + 2], al
jmp short loc_6f2ebb
loc_6f2eb8:
mov byte ptr [esi + 2], cl
loc_6f2ebb:
mov ax, word ptr [esp + 020h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6f2ecb
mov byte ptr [esi + 3], al
jmp short loc_6f2ece
loc_6f2ecb:
mov byte ptr [esi + 3], cl
loc_6f2ece:
mov ax, word ptr [esp + 030h]
mov dl, byte ptr [esp + 02Ch]
mov cl, byte ptr [esp + 028h]
mov word ptr [esi + 0Eh], ax
mov al, byte ptr [esp + 03Ch]
and al, 1
mov byte ptr [esi + 0Ch], dl
mov dl, byte ptr [esp + 024h]
mov byte ptr [esi + 0Bh], cl
mov cx, word ptr [esp + 034h]
shl al, 3
mov word ptr [esi + 010h], cx
mov cl, byte ptr [esi + 0Dh]
and dl, 1
or al, dl
shl al, 1
and cl, 0E5h
or al, cl
mov byte ptr [esi + 0Dh], al
mov word ptr [esi + 018h], 0FFFFh
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and al, 0FEh
mov byte ptr [esi + 0Dh], al
mov al, byte ptr [esp + 038h]
inc edx
mov dword ptr [esi + 014h], edx
mov word ptr [esi + 01Ah], 0
mov byte ptr [esi + 01Ch], al
mov byte ptr [esi + 01Dh], 1
pop esi
ret 038h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859000:byte
extern unk_b6dcc4:byte
extern unk_b6dcd0:byte
extern unk_b6dcd8:byte
extern unk_b6dcda:byte
public _ZN11CAudioZones16RegisterAudioBoxEPcibffffff
public loc_508260
.text segment byte public use32 'CODE'
_ZN11CAudioZones16RegisterAudioBoxEPcibffffff:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr ds:[unk_b6dcc4]
lea ecx, [ebx + ebx*2]
shl ecx, 3
push esi
push edi
lea esi, [ecx + unk_b6dcd0]
mov edi, esi
sub edi, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_508260:
mov dl, byte ptr [eax]
mov byte ptr [edi + eax*1], dl
inc eax
test dl, dl
jne short loc_508260
mov ax, word ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
mov dl, byte ptr [esp + 018h]
fmul dword ptr ds:[unk_859000]
and dl, 1
mov word ptr [ecx + unk_b6dcd8], ax
movzx ax, dl
xor edx, edx
mov dx, word ptr [ecx + unk_b6dcda]
and edx, 0FFFFFFFEh
or eax, edx
mov word ptr [ecx + unk_b6dcda], ax
call near ptr __ftol2
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 0Ch], ax
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 0Eh], ax
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 010h], ax
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 012h], ax
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859000]
mov word ptr [esi + 014h], ax
call near ptr __ftol2
pop edi
inc ebx
mov word ptr [esi + 016h], ax
pop esi
mov dword ptr ds:[unk_b6dcc4], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

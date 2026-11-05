.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
extern _ZN8CWeather14UnderWaternessE:byte
extern unk_858b8c:byte
extern unk_8ad670:byte
extern unk_8ad674:byte
extern unk_b6dc6c:byte
extern unk_b6dc94:byte
extern unk_b6dcbc:byte
extern unk_b6dcc0:byte
extern unk_b6dcd8:byte
extern unk_b6ebb0:byte
public sub_4d8010
public loc_4d8035
public loc_4d8050
public loc_4d8069
public loc_4d806f
public loc_4d807d
public loc_4d809c
.text segment byte public use32 'CODE'
sub_4d8010:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_4d8035
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax], 016h
mov dword ptr [ecx], 0FFFFFFF4h
ret
loc_4d8035:
mov eax, dword ptr ds:[unk_b6dcc0]
test eax, eax
jle short loc_4d8050
mov edx, dword ptr ds:[unk_b6dc94]
imul edx, edx, 01Ch
mov ax, word ptr [edx + unk_b6ebb0]
jmp short loc_4d8069
loc_4d8050:
mov eax, dword ptr ds:[unk_b6dcbc]
test eax, eax
jle short loc_4d806f
mov eax, dword ptr ds:[unk_b6dc6c]
lea eax, [eax + eax*2]
mov ax, word ptr [eax*8 + unk_b6dcd8]
loc_4d8069:
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4d807d
loc_4d806f:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_4d809c
mov eax, 0Eh
loc_4d807d:
mov edx, dword ptr [esp + 4]
movsx eax, ax
shl eax, 3
mov cl, byte ptr [eax + unk_8ad670]
mov byte ptr [edx], cl
mov eax, dword ptr [eax + unk_8ad674]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
ret
loc_4d809c:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov byte ptr [ecx], 017h
mov dword ptr [edx], 0FFFFFF9Ch
ret
db 090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern __ftol2:near
extern unk_859a3c:byte
public sub_5a5bc0
public loc_5a5c63
public loc_5a5c70
public loc_5a5ceb
public loc_5a5cf0
public loc_5a5cf4
public loc_5a5cf6
public loc_5a5d40
public loc_5a5d47
public loc_5a5d4d
public loc_5a5d52
public loc_5a5d9d
public loc_5a5da4
public loc_5a5daa
public loc_5a5daf
public loc_5a5e70
.text segment byte public use32 'CODE'
sub_5a5bc0:
sub esp, 028h
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 02Ch]
push ebx
push ebp
mov ebp, dword ptr [edx]
push esi
mov esi, dword ptr [ecx]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 030h], esi
mov dword ptr [esp + 034h], ebp
mov dword ptr [esp + 018h], ecx
call near ptr _ZN6CTimer7SuspendEv
push 2
push 0
push edi
call near ptr _Z12RwRasterLockP8RwRasterhi
push 2
push 0
push esi
mov ebx, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
push 3
push 0
push ebp
mov dword ptr [esp + 064h], eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edx, dword ptr [esp + 03Ch]
push 2
push 0
push edx
mov esi, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov ebp, eax
mov eax, dword ptr [edi + 0Ch]
imul eax, dword ptr [edi + 010h]
add esp, 030h
test eax, eax
mov dword ptr [esp + 010h], 0
jle near ptr loc_5a5e70
mov eax, dword ptr [esp + 040h]
mov ecx, eax
mov edx, esi
sub ecx, ebx
sub edx, ebx
sub eax, esi
lea edi, [ebx + 2]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 01Ch], eax
jmp short loc_5a5c70
loc_5a5c63:
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 01Ch]
jmp short loc_5a5c70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a5c70:
mov bl, byte ptr [edi - 1]
mov dl, byte ptr [edx + edi*1]
mov cl, byte ptr [esi]
mov byte ptr [esp + 03Dh], bl
mov bl, byte ptr [edi]
mov byte ptr [esp + 03Eh], bl
mov bl, byte ptr [eax + esi*1]
mov al, byte ptr [eax + esi*1 + 1]
mov byte ptr [esp + 045h], al
mov eax, dword ptr [esp + 020h]
mov al, byte ptr [eax + edi*1]
mov byte ptr [esp + 046h], al
mov al, byte ptr [ebp + 3]
mov byte ptr [esp + 02Bh], al
movzx eax, bl
mov byte ptr [esp + 042h], dl
mov dl, byte ptr [edi - 2]
mov dword ptr [esp + 024h], eax
movzx edx, dl
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
movzx eax, cl
fmul dword ptr [esp + 050h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5ceb
movzx ecx, al
test ecx, ecx
jle short loc_5a5cf4
cmp al, 0FFh
jbe short loc_5a5cf0
loc_5a5ceb:
or bl, 0FFh
jmp short loc_5a5cf6
loc_5a5cf0:
mov bl, al
jmp short loc_5a5cf6
loc_5a5cf4:
xor bl, bl
loc_5a5cf6:
movzx ecx, byte ptr [esp + 045h]
movzx edx, byte ptr [esp + 03Dh]
movzx eax, byte ptr [esi + 1]
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
fmul dword ptr [esp + 050h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5d40
movzx ecx, al
test ecx, ecx
jle short loc_5a5d4d
cmp al, 0FFh
jbe short loc_5a5d47
loc_5a5d40:
mov byte ptr [esp + 041h], 0FFh
jmp short loc_5a5d52
loc_5a5d47:
mov byte ptr [esp + 041h], al
jmp short loc_5a5d52
loc_5a5d4d:
mov byte ptr [esp + 041h], 0
loc_5a5d52:
movzx ecx, byte ptr [esp + 046h]
movzx edx, byte ptr [esp + 03Eh]
movzx eax, byte ptr [esp + 042h]
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
fmul dword ptr [esp + 050h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
fmul dword ptr [esp + 04Ch]
faddp st(1), st(0)
fild dword ptr [esp + 024h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5d9d
movzx ecx, al
test ecx, ecx
jle short loc_5a5daa
cmp al, 0FFh
jbe short loc_5a5da4
loc_5a5d9d:
mov byte ptr [esp + 042h], 0FFh
jmp short loc_5a5daf
loc_5a5da4:
mov byte ptr [esp + 042h], al
jmp short loc_5a5daf
loc_5a5daa:
mov byte ptr [esp + 042h], 0
loc_5a5daf:
movzx ecx, byte ptr [ebp]
movzx eax, bl
movzx ebx, byte ptr [esp + 02Bh]
sub ecx, eax
imul ecx, ebx
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a3c]
fiadd dword ptr [esp + 02Ch]
call near ptr __ftol2
movzx edx, byte ptr [ebp + 1]
mov byte ptr [esp + 040h], al
movzx eax, byte ptr [esp + 041h]
sub edx, eax
imul edx, ebx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fiadd dword ptr [esp + 024h]
call near ptr __ftol2
movzx ecx, byte ptr [ebp + 2]
mov byte ptr [esp + 041h], al
movzx eax, byte ptr [esp + 042h]
sub ecx, eax
imul ecx, ebx
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859a3c]
fiadd dword ptr [esp + 024h]
call near ptr __ftol2
mov dl, byte ptr [esp + 040h]
mov cl, byte ptr [esp + 041h]
mov byte ptr [esi], dl
mov edx, dword ptr [esp + 058h]
mov byte ptr [esi + 1], cl
mov ecx, dword ptr [esp + 014h]
mov byte ptr [edx + edi*1], al
mov edx, dword ptr [ecx + 0Ch]
imul edx, dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 010h]
add esi, 4
add edi, 4
add ebp, 4
inc eax
cmp eax, edx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5a5c63
mov edi, ecx
loc_5a5e70:
push edi
call near ptr _Z14RwRasterUnlockP8RwRaster
mov eax, dword ptr [esp + 034h]
push eax
call near ptr _Z14RwRasterUnlockP8RwRaster
mov ecx, dword ptr [esp + 03Ch]
push ecx
call near ptr _Z14RwRasterUnlockP8RwRaster
mov edx, dword ptr [esp + 024h]
push edx
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

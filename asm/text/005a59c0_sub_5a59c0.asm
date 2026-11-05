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
public sub_5a59c0
public loc_5a5a40
public loc_5a5a9d
public loc_5a5aa4
public loc_5a5aaa
public loc_5a5aaf
public loc_5a5afc
public loc_5a5b01
public loc_5a5b05
public loc_5a5b07
public loc_5a5b54
public loc_5a5b58
public loc_5a5b5a
public loc_5a5b93
.text segment byte public use32 'CODE'
sub_5a59c0:
sub esp, 014h
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push ebx
push ebp
mov ebp, dword ptr [eax]
push esi
mov esi, dword ptr [edx]
push edi
mov edi, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], esi
call near ptr _ZN6CTimer7SuspendEv
push 2
push 0
push ebp
call near ptr _Z12RwRasterLockP8RwRasterhi
push 2
push 0
push edi
mov ebx, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
push 3
push 0
push esi
mov dword ptr [esp + 054h], eax
mov dword ptr [esp + 050h], ebx
call near ptr _Z12RwRasterLockP8RwRasterhi
mov esi, eax
mov eax, dword ptr [ebp + 0Ch]
imul eax, dword ptr [ebp + 010h]
add esp, 024h
test eax, eax
mov dword ptr [esp + 010h], 0
jle near ptr loc_5a5b93
mov edi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
add edi, 2
sub ebx, eax
mov dword ptr [esp + 018h], ebx
jmp short loc_5a5a40
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a5a40:
mov dl, byte ptr [edi - 2]
mov ecx, dword ptr [esp + 02Ch]
mov cl, byte ptr [ecx]
mov al, byte ptr [esi]
mov bl, byte ptr [edi - 1]
movzx edx, dl
mov dword ptr [esp + 014h], edx
movzx ecx, cl
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
movzx edx, al
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
mov byte ptr [esp + 031h], bl
fmul dword ptr [esp + 038h]
mov bl, byte ptr [edi]
mov byte ptr [esp + 032h], bl
faddp st(1), st(0)
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5a9d
movzx ecx, al
test ecx, ecx
jle short loc_5a5aaa
cmp al, 0FFh
jbe short loc_5a5aa4
loc_5a5a9d:
mov byte ptr [esp + 028h], 0FFh
jmp short loc_5a5aaf
loc_5a5aa4:
mov byte ptr [esp + 028h], al
jmp short loc_5a5aaf
loc_5a5aaa:
mov byte ptr [esp + 028h], 0
loc_5a5aaf:
movzx eax, byte ptr [esp + 031h]
mov ecx, dword ptr [esp + 02Ch]
movzx edx, byte ptr [ecx + 1]
mov dword ptr [esp + 014h], eax
movzx eax, byte ptr [esi + 1]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5afc
movzx ecx, al
test ecx, ecx
jle short loc_5a5b05
cmp al, 0FFh
jbe short loc_5a5b01
loc_5a5afc:
or bl, 0FFh
jmp short loc_5a5b07
loc_5a5b01:
mov bl, al
jmp short loc_5a5b07
loc_5a5b05:
xor bl, bl
loc_5a5b07:
movzx ecx, byte ptr [esp + 032h]
mov edx, dword ptr [esp + 018h]
movzx eax, byte ptr [edx + edi*1]
mov dword ptr [esp + 014h], ecx
movzx ecx, byte ptr [esi + 2]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr [esp + 03Ch]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fild dword ptr [esp + 014h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5b54
movzx ecx, al
test ecx, ecx
jle short loc_5a5b58
cmp al, 0FFh
jbe short loc_5a5b5a
loc_5a5b54:
or al, 0FFh
jmp short loc_5a5b5a
loc_5a5b58:
xor al, al
loc_5a5b5a:
mov dl, byte ptr [esp + 028h]
mov byte ptr [esi], dl
mov edx, dword ptr [esp + 02Ch]
mov byte ptr [esi + 2], al
mov eax, dword ptr [esp + 010h]
mov byte ptr [esi + 1], bl
mov ecx, dword ptr [ebp + 0Ch]
imul ecx, dword ptr [ebp + 010h]
add edx, 4
add edi, 4
add esi, 4
inc eax
cmp eax, ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5a5a40
mov edi, dword ptr [esp + 01Ch]
loc_5a5b93:
push ebp
call near ptr _Z14RwRasterUnlockP8RwRaster
push edi
call near ptr _Z14RwRasterUnlockP8RwRaster
mov edx, dword ptr [esp + 028h]
push edx
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

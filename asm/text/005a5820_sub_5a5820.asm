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
public sub_5a5820
public loc_5a5880
public loc_5a5884
public loc_5a58d4
public loc_5a58db
public loc_5a58e1
public loc_5a58e6
public loc_5a591c
public loc_5a5921
public loc_5a5925
public loc_5a5927
public loc_5a5962
public loc_5a5966
public loc_5a5968
public loc_5a59a2
.text segment byte public use32 'CODE'
sub_5a5820:
sub esp, 014h
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push ebx
push ebp
mov ebp, dword ptr [eax]
push esi
mov esi, dword ptr [ecx]
mov dword ptr [esp + 01Ch], esi
call near ptr _ZN6CTimer7SuspendEv
push 2
push 0
push ebp
call near ptr _Z12RwRasterLockP8RwRasterhi
push 3
push 0
push esi
mov ebx, eax
call near ptr _Z12RwRasterLockP8RwRasterhi
mov edx, dword ptr [ebp + 0Ch]
imul edx, dword ptr [ebp + 010h]
add esp, 018h
test edx, edx
mov ecx, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], 0
jle near ptr loc_5a59a2
sub eax, ebx
push edi
lea edi, [ecx + 1]
lea esi, [ebx + 2]
mov dword ptr [esp + 010h], eax
jmp short loc_5a5884
loc_5a5880:
mov ecx, dword ptr [esp + 018h]
loc_5a5884:
mov cl, byte ptr [ecx + 3]
mov dl, byte ptr [esi - 1]
mov al, byte ptr [edi - 1]
mov bl, byte ptr [edi]
mov byte ptr [esp + 02Fh], cl
mov cl, byte ptr [esi - 2]
mov byte ptr [esp + 029h], dl
mov dl, byte ptr [esi]
movzx ecx, cl
mov dword ptr [esp + 01Ch], ecx
mov byte ptr [esp + 02Ah], dl
movzx edx, al
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr [esp + 034h]
fild dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a58d4
movzx ecx, al
test ecx, ecx
jle short loc_5a58e1
cmp al, 0FFh
jbe short loc_5a58db
loc_5a58d4:
mov byte ptr [esp + 02Ch], 0FFh
jmp short loc_5a58e6
loc_5a58db:
mov byte ptr [esp + 02Ch], al
jmp short loc_5a58e6
loc_5a58e1:
mov byte ptr [esp + 02Ch], 0
loc_5a58e6:
movzx eax, byte ptr [esp + 029h]
mov dword ptr [esp + 01Ch], eax
movzx ecx, bl
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr [esp + 034h]
fild dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a591c
movzx ecx, al
test ecx, ecx
jle short loc_5a5925
cmp al, 0FFh
jbe short loc_5a5921
loc_5a591c:
or bl, 0FFh
jmp short loc_5a5927
loc_5a5921:
mov bl, al
jmp short loc_5a5927
loc_5a5925:
xor bl, bl
loc_5a5927:
movzx edx, byte ptr [esp + 02Ah]
mov eax, dword ptr [esp + 010h]
movzx ecx, byte ptr [eax + esi*1]
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr [esp + 034h]
fild dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
call near ptr __ftol2
cmp al, 0FFh
ja short loc_5a5962
movzx ecx, al
test ecx, ecx
jle short loc_5a5966
cmp al, 0FFh
jbe short loc_5a5968
loc_5a5962:
or al, 0FFh
jmp short loc_5a5968
loc_5a5966:
xor al, al
loc_5a5968:
mov dl, byte ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [edi - 1], dl
mov dl, byte ptr [esp + 02Fh]
mov byte ptr [ecx + esi*1], al
mov eax, dword ptr [esp + 014h]
mov byte ptr [edi], bl
mov byte ptr [edi + 2], dl
mov ecx, dword ptr [ebp + 0Ch]
imul ecx, dword ptr [ebp + 010h]
add esi, 4
add edi, 4
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_5a5880
mov esi, dword ptr [esp + 020h]
pop edi
loc_5a59a2:
push ebp
call near ptr _Z14RwRasterUnlockP8RwRaster
push esi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 8
pop esi
pop ebp
pop ebx
add esp, 014h
jmp near ptr _ZN6CTimer6ResumeEv
db 090h,090h,090h,090h
.text ends
end

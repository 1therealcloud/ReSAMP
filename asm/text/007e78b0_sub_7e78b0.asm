.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e78b0
public loc_7e791b
public loc_7e7931
public loc_7e7963
public loc_7e7973
public loc_7e797d
public loc_7e79f1
public loc_7e7a06
.text segment byte public use32 'CODE'
sub_7e78b0:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push edi
mov ecx, dword ptr [eax + 016B4h]
cmp ecx, 0Dh
jle short loc_7e791b
mov esi, dword ptr [esp + 01Ch]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
add edx, -0Dh
mov dword ptr [eax + 016B4h], edx
mov word ptr [eax + 016B0h], si
jmp short loc_7e7931
loc_7e791b:
mov edx, dword ptr [esp + 01Ch]
shl edx, cl
or word ptr [eax + 016B0h], dx
add ecx, 3
mov dword ptr [eax + 016B4h], ecx
loc_7e7931:
mov ecx, dword ptr [eax + 016B4h]
mov edi, dword ptr [esp + 014h]
cmp ecx, 8
jle short loc_7e7963
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
jmp short loc_7e7973
loc_7e7963:
test ecx, ecx
jle short loc_7e797d
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
loc_7e7973:
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
inc ecx
mov dword ptr [eax + 014h], ecx
loc_7e797d:
mov edx, dword ptr [eax + 8]
mov esi, dword ptr [eax + 014h]
mov ecx, dword ptr [esp + 018h]
mov word ptr [eax + 016B0h], 0
mov dword ptr [eax + 016B4h], 0
mov dword ptr [eax + 016ACh], 8
mov byte ptr [edx + esi*1], cl
mov esi, dword ptr [eax + 014h]
mov ebx, dword ptr [eax + 8]
xor edx, edx
inc esi
mov dl, ch
mov dword ptr [eax + 014h], esi
mov byte ptr [esi + ebx*1], dl
mov edx, dword ptr [eax + 014h]
mov ebx, dword ptr [eax + 8]
inc edx
mov dword ptr [eax + 014h], edx
mov esi, edx
mov dl, cl
not dl
mov byte ptr [esi + ebx*1], dl
mov edx, dword ptr [eax + 014h]
inc edx
xor ebx, ebx
mov dword ptr [eax + 014h], edx
mov esi, edx
mov edx, ecx
not edx
mov bl, dh
mov edx, dword ptr [eax + 8]
mov byte ptr [esi + edx*1], bl
mov ebx, dword ptr [eax + 014h]
inc ebx
test ecx, ecx
mov dword ptr [eax + 014h], ebx
mov edx, ebx
je short loc_7e7a06
mov esi, ecx
loc_7e79f1:
mov ecx, dword ptr [eax + 8]
mov bl, byte ptr [edi]
mov byte ptr [edx + ecx*1], bl
mov ecx, dword ptr [eax + 014h]
inc ecx
inc edi
dec esi
mov dword ptr [eax + 014h], ecx
mov edx, ecx
jne short loc_7e79f1
loc_7e7a06:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

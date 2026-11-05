.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern _malloc:near
extern unk_88de60:byte
extern unk_88de78:byte
extern unk_c9af70:byte
public _asctime
public loc_832610
public loc_832613
public loc_832629
.text segment byte public use32 'CODE'
_asctime:
push ecx
push ebx
push ebp
push esi
push edi
call near ptr __getptd
mov esi, eax
cmp dword ptr [esi + 03Ch], 0
jne short loc_832610
push 01Ah
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr [esi + 03Ch], eax
mov edx, offset unk_c9af70
je short loc_832613
loc_832610:
mov edx, dword ptr [esi + 03Ch]
loc_832613:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 018h]
lea edi, [eax + eax*2]
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esp + 010h], edx
lea ebp, [eax + eax*2]
xor esi, esi
loc_832629:
mov al, byte ptr [edi + esi*1 + unk_88de60]
mov byte ptr [edx], al
mov al, byte ptr [esi + ebp*1 + unk_88de78]
inc esi
mov byte ptr [edx + 4], al
inc edx
cmp esi, 3
jl short loc_832629
mov byte ptr [edx], 020h
add edx, 4
mov byte ptr [edx], 020h
mov eax, dword ptr [ecx + 0Ch]
lea esi, [edx + 1]
cdq
push 0Ah
pop edi
mov ebx, edi
idiv ebx
mov bl, 030h
mov ebp, edi
push 064h
add al, bl
mov byte ptr [esi], al
add dl, bl
inc esi
mov byte ptr [esi], dl
mov byte ptr [esi + 1], 020h
mov eax, dword ptr [ecx + 8]
cdq
idiv ebp
add esi, 2
add al, bl
mov byte ptr [esi], al
add dl, bl
inc esi
mov byte ptr [esi], dl
mov byte ptr [esi + 1], 03Ah
mov eax, dword ptr [ecx + 4]
cdq
idiv ebp
add esi, 2
add al, bl
mov byte ptr [esi], al
add dl, bl
inc esi
mov byte ptr [esi], dl
mov byte ptr [esi + 1], 03Ah
mov eax, dword ptr [ecx]
cdq
idiv ebp
add esi, 2
pop ebp
push 064h
add al, bl
mov byte ptr [esi], al
add dl, bl
inc esi
mov byte ptr [esi], dl
mov byte ptr [esi + 1], 020h
mov eax, dword ptr [ecx + 014h]
cdq
idiv ebp
mov ebp, edi
add esi, 2
add eax, 013h
cdq
idiv ebp
add al, bl
mov byte ptr [esi], al
add dl, bl
inc esi
mov byte ptr [esi], dl
mov eax, dword ptr [ecx + 014h]
cdq
pop ecx
idiv ecx
lea ecx, [esi + 1]
mov eax, edx
cdq
idiv edi
pop edi
add al, bl
mov byte ptr [ecx], al
mov eax, dword ptr [esp + 0Ch]
inc ecx
add dl, bl
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], 0Ah
and byte ptr [ecx + 2], 0
pop esi
pop ebp
pop ebx
pop ecx
ret
.text ends
end

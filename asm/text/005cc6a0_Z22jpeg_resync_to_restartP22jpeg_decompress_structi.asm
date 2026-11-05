.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
public _Z22jpeg_resync_to_restartP22jpeg_decompress_structi
public loc_5cc6d0
public loc_5cc6d8
public loc_5cc6df
public loc_5cc735
public loc_5cc73a
public loc_5cc76c
public loc_5cc784
public loc_5cc78b
.text segment byte public use32 'CODE'
_Z22jpeg_resync_to_restartP22jpeg_decompress_structi:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi]
mov esi, dword ptr [edi + 017Ch]
mov dword ptr [eax + 014h], 079h
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], esi
mov edx, dword ptr [edi]
mov dword ptr [edx + 01Ch], ebp
mov eax, dword ptr [edi]
push -1
push edi
call dword ptr [eax + 4]
add esp, 8
loc_5cc6d0:
cmp esi, 0C0h
jge short loc_5cc6df
loc_5cc6d8:
mov ebx, 2
jmp short loc_5cc73a
loc_5cc6df:
cmp esi, 0D0h
jl short loc_5cc735
cmp esi, 0D7h
jg short loc_5cc735
lea ecx, [ebp + 1]
and ecx, 7
add ecx, 0D0h
cmp esi, ecx
je short loc_5cc735
lea edx, [ebp + 2]
and edx, 7
add edx, 0D0h
cmp esi, edx
je short loc_5cc735
lea eax, [ebp - 1]
and eax, 7
add eax, 0D0h
cmp esi, eax
je short loc_5cc6d8
lea ecx, [ebp - 2]
and ecx, 7
add ecx, 0D0h
cmp esi, ecx
je short loc_5cc6d8
mov ebx, 1
jmp short loc_5cc73a
loc_5cc735:
mov ebx, 3
loc_5cc73a:
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 061h
mov eax, dword ptr [edi]
mov dword ptr [eax + 018h], esi
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 01Ch], ebx
mov edx, dword ptr [edi]
push 4
push edi
call dword ptr [edx + 4]
add esp, 8
dec ebx
je short loc_5cc78b
dec ebx
je short loc_5cc76c
dec ebx
jne near ptr loc_5cc6d0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_5cc76c:
push edi
call near ptr ?next_marker@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
add esp, 4
test al, al
je short loc_5cc784
mov esi, dword ptr [edi + 017Ch]
jmp near ptr loc_5cc6d0
loc_5cc784:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5cc78b:
mov dword ptr [edi + 017Ch], 0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end

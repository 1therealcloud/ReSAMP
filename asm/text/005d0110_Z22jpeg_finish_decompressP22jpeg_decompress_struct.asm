.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z:near
public _Z22jpeg_finish_decompressP22jpeg_decompress_struct
public loc_5d0126
public loc_5d0146
public loc_5d0159
public loc_5d0169
public loc_5d0186
public loc_5d0189
public loc_5d0196
public loc_5d01b3
public loc_5d01c7
.text segment byte public use32 'CODE'
_Z22jpeg_finish_decompressP22jpeg_decompress_struct:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
cmp eax, 0CDh
je short loc_5d0126
cmp eax, 0CEh
jne short loc_5d0159
loc_5d0126:
mov cl, byte ptr [esi + 040h]
test cl, cl
jne short loc_5d0159
mov eax, dword ptr [esi + 078h]
cmp eax, dword ptr [esi + 060h]
jae short loc_5d0146
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 043h
mov edx, dword ptr [esi]
push esi
call dword ptr [edx]
add esp, 4
loc_5d0146:
mov eax, dword ptr [esi + 0180h]
push esi
call dword ptr [eax + 4]
mov dword ptr [esi + 014h], 0D2h
jmp short loc_5d0186
loc_5d0159:
cmp eax, 0CFh
jne short loc_5d0169
mov dword ptr [esi + 014h], 0D2h
jmp short loc_5d0189
loc_5d0169:
cmp eax, 0D2h
je short loc_5d0189
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 014h], 014h
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 014h]
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esi]
push esi
call dword ptr [ecx]
loc_5d0186:
add esp, 4
loc_5d0189:
mov edx, dword ptr [esi + 0190h]
mov al, byte ptr [edx + 011h]
test al, al
jne short loc_5d01b3
loc_5d0196:
mov eax, dword ptr [esi + 0190h]
push esi
call dword ptr [eax]
add esp, 4
test eax, eax
je short loc_5d01c7
mov ecx, dword ptr [esi + 0190h]
mov al, byte ptr [ecx + 011h]
test al, al
je short loc_5d0196
loc_5d01b3:
mov edx, dword ptr [esi + 018h]
push esi
call dword ptr [edx + 018h]
push esi
call near ptr ?jpeg_abort@D3DX@@YGXPAUjpeg_common_struct@1@@Z
add esp, 8
mov al, 1
pop esi
ret
loc_5d01c7:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end

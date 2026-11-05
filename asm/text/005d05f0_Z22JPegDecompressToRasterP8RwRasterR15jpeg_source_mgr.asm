.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_start_output@D3DX@@YGHPAUjpeg_decompress_struct@1@H@Z:near
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z14RwRasterUnlockP8RwRaster:near
extern _Z14jpeg_std_errorP14jpeg_error_mgr:near
extern _Z16jpeg_read_headerP22jpeg_decompress_structh:near
extern _Z21jpeg_CreateDecompressP22jpeg_decompress_structij:near
extern _Z21jpeg_start_decompressP22jpeg_decompress_struct:near
extern _Z22jpeg_finish_decompressP22jpeg_decompress_struct:near
extern _Z23jpeg_destroy_decompressP22jpeg_decompress_struct:near
extern _Z33CopyCameraRasterScanlineToTextureP8RwRasterijj:near
extern pDst:byte
extern unk_bd0170:byte
public _Z22JPegDecompressToRasterP8RwRasterR15jpeg_source_mgr
public loc_5d0652
public loc_5d0684
public loc_5d06b0
public loc_5d06f7
public loc_5d06f9
public loc_5d071f
.text segment byte public use32 'CODE'
_Z22JPegDecompressToRasterP8RwRasterR15jpeg_source_mgr:
push ebp
mov ebp, esp
sub esp, 0238h
lea eax, [ebp - 0238h]
push eax
call near ptr _Z14jpeg_std_errorP14jpeg_error_mgr
push 01B0h
lea ecx, [ebp - 01B4h]
push 03Eh
push ecx
mov dword ptr [ebp - 01B4h], eax
call near ptr _Z21jpeg_CreateDecompressP22jpeg_decompress_structij
mov edx, dword ptr [ebp + 0Ch]
lea eax, [ebp - 01B4h]
push 1
push eax
mov dword ptr [ebp - 019Ch], edx
call near ptr _Z16jpeg_read_headerP22jpeg_decompress_structh
add esp, 018h
cmp eax, 1
je short loc_5d0652
lea ecx, [ebp - 01B4h]
push ecx
call near ptr _Z23jpeg_destroy_decompressP22jpeg_decompress_struct
add esp, 4
xor al, al
mov esp, ebp
pop ebp
ret
loc_5d0652:
lea edx, [ebp - 01B4h]
push edx
mov dword ptr [ebp - 0170h], 2
call near ptr _Z21jpeg_start_decompressP22jpeg_decompress_struct
add esp, 4
test al, al
jne short loc_5d0684
lea eax, [ebp - 01B4h]
push eax
call near ptr _Z23jpeg_destroy_decompressP22jpeg_decompress_struct
add esp, 4
xor al, al
mov esp, ebp
pop ebp
ret
loc_5d0684:
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
push 1
push 0
push edi
xor esi, esi
xor bl, bl
call near ptr _Z12RwRasterLockP8RwRasterhi
mov ecx, dword ptr [ebp - 013Ch]
mov dword ptr ds:[pDst], eax
mov eax, dword ptr [ebp - 0154h]
add esp, 0Ch
cmp ecx, eax
jae short loc_5d06f9
loc_5d06b0:
push 1
lea edx, [ebp - 4]
push edx
lea eax, [ebp - 01B4h]
push eax
mov dword ptr [ebp - 4], offset unk_bd0170
call near ptr ?jpeg_start_output@D3DX@@YGHPAUjpeg_decompress_struct@1@H@Z
add esp, 0Ch
cmp eax, 1
jne short loc_5d06f7
push 0240h
push 040h
push esi
push edi
mov bl, al
call near ptr _Z33CopyCameraRasterScanlineToTextureP8RwRasterijj
mov ecx, dword ptr [ebp - 013Ch]
mov eax, dword ptr [ebp - 0154h]
add esp, 010h
inc esi
cmp ecx, eax
jb short loc_5d06b0
jmp short loc_5d06f9
loc_5d06f7:
xor bl, bl
loc_5d06f9:
push edi
call near ptr _Z14RwRasterUnlockP8RwRaster
add esp, 4
test bl, bl
mov dword ptr ds:[pDst], 0
je short loc_5d071f
lea edx, [ebp - 01B4h]
push edx
call near ptr _Z22jpeg_finish_decompressP22jpeg_decompress_struct
add esp, 4
loc_5d071f:
lea eax, [ebp - 01B4h]
push eax
call near ptr _Z23jpeg_destroy_decompressP22jpeg_decompress_struct
add esp, 4
pop edi
pop esi
mov al, bl
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

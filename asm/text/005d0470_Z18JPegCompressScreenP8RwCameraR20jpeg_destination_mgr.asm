.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_CreateCompress@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z:near
extern ?jpeg_destroy_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jpeg_finish_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:near
extern ?jpeg_start_compress@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:near
extern ?jpeg_write_scanlines@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAEI@Z:near
extern _Z12RsGrabScreenP8RwCamera:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14jpeg_std_errorP14jpeg_error_mgr:near
public _Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr
public loc_5d0510
public loc_5d0546
.text segment byte public use32 'CODE'
_Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr:
sub esp, 01F0h
mov eax, dword ptr [esp + 01F4h]
push ebx
push esi
push edi
push eax
call near ptr _Z12RsGrabScreenP8RwCamera
lea ecx, [esp + 017Ch]
push ecx
mov esi, eax
call near ptr _Z14jpeg_std_errorP14jpeg_error_mgr
push 0168h
lea edx, [esp + 01Ch]
push 03Eh
push edx
mov dword ptr [esp + 024h], eax
call near ptr ?jpeg_CreateCompress@D3DX@@YGXPAUjpeg_compress_struct@1@HI@Z
lea eax, [esp + 024h]
mov edi, 2
push eax
mov dword ptr [esp + 050h], edi
call near ptr ?jpeg_set_defaults@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esp + 021Ch]
mov dword ptr [esp + 044h], ecx
mov edx, dword ptr [esi + 8]
lea ecx, [esp + 028h]
push 1
push ecx
mov dword ptr [esp + 050h], edx
mov dword ptr [esp + 054h], 4
mov dword ptr [esp + 0E8h], edi
mov dword ptr [esp + 048h], eax
call near ptr ?jpeg_start_compress@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
mov edx, dword ptr [esp + 0100h]
mov eax, dword ptr [esp + 050h]
mov edi, dword ptr [esi + 014h]
add esp, 020h
xor ebx, ebx
cmp edx, eax
mov dword ptr [esp + 0Ch], edi
jae short loc_5d0546
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d0510:
mov eax, dword ptr [esi + 4]
imul eax, ebx
lea ecx, [edi + eax*4]
push 1
lea edx, [esp + 010h]
push edx
lea eax, [esp + 018h]
push eax
mov dword ptr [esp + 018h], ecx
call near ptr ?jpeg_write_scanlines@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAEI@Z
add esp, 0Ch
cmp eax, 1
jne short loc_5d0546
mov ecx, dword ptr [esp + 0E0h]
mov eax, dword ptr [esp + 030h]
inc ebx
cmp ecx, eax
jb short loc_5d0510
loc_5d0546:
lea edx, [esp + 010h]
push edx
call near ptr ?jpeg_finish_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
lea eax, [esp + 014h]
push eax
call near ptr ?jpeg_destroy_compress@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
push esi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 01F0h
ret
db 090h,090h,090h
.text ends
end

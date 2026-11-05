.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr:near
extern _Z21BufferInitDestinationP20jpeg_compress_struct:near
extern _Z21BufferTermDestinationP20jpeg_compress_struct:near
extern _Z23BufferEmptyOutputBufferP20jpeg_compress_struct:near
extern g_tmp_buffer:byte
extern g_tmp_buffer_offset:byte
extern g_tmp_buffer_size:byte
public _Z26JPegCompressScreenToBufferP8RwCameraPPcPj
.text segment byte public use32 'CODE'
_Z26JPegCompressScreenToBufferP8RwCameraPPcPj:
sub esp, 014h
mov eax, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 024h]
mov dword ptr ds:[g_tmp_buffer], eax
mov ecx, dword ptr [esi]
mov eax, dword ptr [esp + 01Ch]
lea edx, [esp + 4]
push edx
push eax
mov dword ptr ds:[g_tmp_buffer_size], ecx
mov dword ptr ds:[g_tmp_buffer_offset], 0
mov dword ptr [esp + 014h], offset _Z21BufferInitDestinationP20jpeg_compress_struct
mov dword ptr [esp + 018h], offset _Z23BufferEmptyOutputBufferP20jpeg_compress_struct
mov dword ptr [esp + 01Ch], offset _Z21BufferTermDestinationP20jpeg_compress_struct
call near ptr _Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr
mov ecx, dword ptr ds:[g_tmp_buffer_offset]
add esp, 8
mov dword ptr [esi], ecx
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

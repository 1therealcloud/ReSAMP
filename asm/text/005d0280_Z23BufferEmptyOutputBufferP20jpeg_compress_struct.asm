.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _screenshotFileBuf:byte
extern g_tmp_buffer:byte
extern g_tmp_buffer_offset:byte
extern g_tmp_buffer_size:byte
public _Z23BufferEmptyOutputBufferP20jpeg_compress_struct
public loc_5d02b9
.text segment byte public use32 'CODE'
_Z23BufferEmptyOutputBufferP20jpeg_compress_struct:
mov eax, dword ptr ds:[g_tmp_buffer_offset]
push esi
mov esi, dword ptr ds:[g_tmp_buffer_size]
lea ecx, [eax + 032000h]
cmp ecx, esi
mov edx, 032000h
jae short loc_5d02b9
push edi
mov edi, dword ptr ds:[g_tmp_buffer]
mov edi, dword ptr [edi]
add edi, eax
mov ecx, 0C800h
mov esi, offset _screenshotFileBuf
rep movsd
add dword ptr ds:[g_tmp_buffer_offset], edx
pop edi
loc_5d02b9:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 018h]
mov dword ptr [ecx], offset _screenshotFileBuf
mov eax, dword ptr [eax + 018h]
mov dword ptr [eax + 4], edx
mov al, 1
pop esi
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _screenshotFileBuf:byte
extern g_tmp_buffer:byte
extern g_tmp_buffer_offset:byte
extern g_tmp_buffer_size:byte
public _Z21BufferTermDestinationP20jpeg_compress_struct
public loc_5d031b
.text segment byte public use32 'CODE'
_Z21BufferTermDestinationP20jpeg_compress_struct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov ecx, dword ptr [ecx]
mov eax, dword ptr ds:[g_tmp_buffer_offset]
sub ecx, offset _screenshotFileBuf
push esi
mov esi, dword ptr ds:[g_tmp_buffer_size]
lea edx, [eax + ecx*1]
cmp edx, esi
jae short loc_5d031b
mov edx, dword ptr ds:[g_tmp_buffer]
push edi
mov edi, dword ptr [edx]
add edi, eax
mov eax, ecx
shr ecx, 2
mov esi, offset _screenshotFileBuf
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
add dword ptr ds:[g_tmp_buffer_offset], 032000h
pop edi
loc_5d031b:
pop esi
ret
db 090h,090h,090h
.text ends
end

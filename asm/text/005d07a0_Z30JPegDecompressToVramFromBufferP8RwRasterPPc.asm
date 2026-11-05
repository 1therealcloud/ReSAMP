.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10InitSourceP22jpeg_decompress_struct:near
extern _Z10TermSourceP22jpeg_decompress_struct:near
extern _Z19BufferSkipInputDataP22jpeg_decompress_structl:near
extern _Z21BufferFillInputBufferP22jpeg_decompress_struct:near
extern _Z22JPegDecompressToRasterP8RwRasterR15jpeg_source_mgr:near
extern _Z22jpeg_resync_to_restartP22jpeg_decompress_structi:near
extern _screenshotFileBuf:byte
extern unk_ba67e0:byte
extern unk_bd0b70:byte
public _Z30JPegDecompressToVramFromBufferP8RwRasterPPc
public loc_5d07b1
.text segment byte public use32 'CODE'
_Z30JPegDecompressToVramFromBufferP8RwRasterPPc:
mov eax, dword ptr [esp + 8]
sub esp, 01Ch
test eax, eax
jne short loc_5d07b1
xor al, al
add esp, 01Ch
ret
loc_5d07b1:
push esi
mov esi, dword ptr ds:[unk_ba67e0]
push edi
mov ecx, 0C800h
mov edi, offset _screenshotFileBuf
rep movsd
mov ecx, dword ptr [esp + 028h]
lea eax, [esp + 8]
push eax
push ecx
mov dword ptr ds:[unk_bd0b70], 0
mov dword ptr [esp + 018h], offset _Z10InitSourceP22jpeg_decompress_struct
mov dword ptr [esp + 01Ch], offset _Z21BufferFillInputBufferP22jpeg_decompress_struct
mov dword ptr [esp + 020h], offset _Z19BufferSkipInputDataP22jpeg_decompress_structl
mov dword ptr [esp + 024h], offset _Z22jpeg_resync_to_restartP22jpeg_decompress_structi
mov dword ptr [esp + 028h], offset _Z10TermSourceP22jpeg_decompress_struct
mov dword ptr [esp + 010h], offset _screenshotFileBuf
call near ptr _Z22JPegDecompressToRasterP8RwRasterR15jpeg_source_mgr
add esp, 8
pop edi
mov al, 1
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

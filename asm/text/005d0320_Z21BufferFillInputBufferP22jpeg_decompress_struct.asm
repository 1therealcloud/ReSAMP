.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _screenshotFileBuf:byte
extern unk_ba67e0:byte
extern unk_bd0b70:byte
public _Z21BufferFillInputBufferP22jpeg_decompress_struct
.text segment byte public use32 'CODE'
_Z21BufferFillInputBufferP22jpeg_decompress_struct:
mov edx, dword ptr ds:[unk_ba67e0]
mov eax, dword ptr ds:[unk_bd0b70]
push esi
push edi
lea esi, [eax + edx*1]
mov ecx, 0C800h
mov edi, offset _screenshotFileBuf
rep movsd
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 018h]
mov dword ptr [edx], offset _screenshotFileBuf
mov ecx, dword ptr [ecx + 018h]
add eax, 032000h
pop edi
mov dword ptr ds:[unk_bd0b70], eax
mov dword ptr [ecx + 4], 032000h
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

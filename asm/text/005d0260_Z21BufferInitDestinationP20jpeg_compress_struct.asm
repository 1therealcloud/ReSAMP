.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _screenshotFileBuf:byte
public _Z21BufferInitDestinationP20jpeg_compress_struct
.text segment byte public use32 'CODE'
_Z21BufferInitDestinationP20jpeg_compress_struct:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov dword ptr [ecx], offset _screenshotFileBuf
mov edx, dword ptr [eax + 018h]
mov dword ptr [edx + 4], 032000h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

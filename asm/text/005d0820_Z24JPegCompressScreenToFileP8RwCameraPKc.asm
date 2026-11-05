.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15InitDestinationP20jpeg_compress_struct:near
extern _Z17HDTermDestinationP20jpeg_compress_struct:near
extern _Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr:near
extern _Z19HDEmptyOutputBufferP20jpeg_compress_struct:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _screenshotFileHandle:byte
extern aWb:byte
public _Z24JPegCompressScreenToFileP8RwCameraPKc
public loc_5d0873
.text segment byte public use32 'CODE'
_Z24JPegCompressScreenToFileP8RwCameraPKc:
mov eax, dword ptr [esp + 8]
sub esp, 014h
push offset aWb
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
mov dword ptr ds:[_screenshotFileHandle], eax
jle short loc_5d0873
mov edx, dword ptr [esp + 018h]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push edx
mov dword ptr [esp + 010h], offset _Z15InitDestinationP20jpeg_compress_struct
mov dword ptr [esp + 014h], offset _Z19HDEmptyOutputBufferP20jpeg_compress_struct
mov dword ptr [esp + 018h], offset _Z17HDTermDestinationP20jpeg_compress_struct
call near ptr _Z18JPegCompressScreenP8RwCameraR20jpeg_destination_mgr
mov eax, dword ptr ds:[_screenshotFileHandle]
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 0Ch
loc_5d0873:
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

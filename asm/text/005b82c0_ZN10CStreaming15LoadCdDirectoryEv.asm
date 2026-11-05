.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetGTA3ImgSizev:near
extern _ZN10CStreaming12ms_imageSizeE:byte
extern _ZN10CStreaming15LoadCdDirectoryEPKci:near
extern _ZN10CStreaming15ms_imageOffsetsE:byte
extern _ZN10CStreaming16ms_lastImageReadE:byte
extern _ZN10CStreaming19ms_bLoadingBigModelE:byte
extern _ZN10CStreaming8ms_filesE:byte
extern unk_8e4c90:byte
extern unk_8e4c94:byte
extern unk_8e4c98:byte
extern unk_8e4c9c:byte
extern unk_8e4ca0:byte
public _ZN10CStreaming15LoadCdDirectoryEv
public loc_5b8301
public loc_5b8318
public loc_5b8323
public loc_5b8324
.text segment byte public use32 'CODE'
_ZN10CStreaming15LoadCdDirectoryEv:
or eax, 0FFFFFFFFh
mov dword ptr ds:[unk_8e4c90], eax
mov dword ptr ds:[unk_8e4c94], eax
mov dword ptr ds:[unk_8e4c98], eax
push ebx
mov dword ptr ds:[unk_8e4c9c], eax
xor ebx, ebx
push edi
mov dword ptr ds:[_ZN10CStreaming15ms_imageOffsetsE], ebx
mov dword ptr ds:[unk_8e4ca0], eax
call near ptr _Z14GetGTA3ImgSizev
mov dword ptr ds:[_ZN10CStreaming12ms_imageSizeE], eax
mov al, byte ptr ds:[_ZN10CStreaming8ms_filesE]
xor edi, edi
db 03Ah,0C3h ; cmp al, bl
je short loc_5b8324
push esi
mov esi, offset _ZN10CStreaming8ms_filesE
loc_5b8301:
cmp esi, offset _ZN10CStreaming19ms_bLoadingBigModelE
jge short loc_5b8323
cmp byte ptr [esi + 028h], bl
je short loc_5b8318
push edi
push esi
call near ptr _ZN10CStreaming15LoadCdDirectoryEPKci
add esp, 8
loc_5b8318:
mov al, byte ptr [esi + 030h]
add esi, 030h
inc edi
db 03Ah,0C3h ; cmp al, bl
jne short loc_5b8301
loc_5b8323:
pop esi
loc_5b8324:
mov eax, dword ptr ds:[_ZN10CStreaming12ms_imageSizeE]
shr eax, 0Bh
pop edi
mov dword ptr ds:[_ZN10CStreaming16ms_lastImageReadE], ebx
mov dword ptr ds:[_ZN10CStreaming12ms_imageSizeE], eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

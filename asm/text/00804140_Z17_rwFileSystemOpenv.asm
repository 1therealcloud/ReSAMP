.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __RwCheckFileReadable:near
extern _fclose:near
extern _feof:near
extern _fflush:near
extern _fgets:near
extern _fopen:near
extern _fputs:near
extern _fread:near
extern _fseek:near
extern _ftell:near
extern _fwrite:near
public _Z17_rwFileSystemOpenv
.text segment byte public use32 'CODE'
_Z17_rwFileSystemOpenv:
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0C4h], offset __RwCheckFileReadable
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0C8h], offset _fopen
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0CCh], offset _fclose
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0D0h], offset _fread
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0D4h], offset _fwrite
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0D8h], offset _fgets
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0DCh], offset _fputs
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0E0h], offset _feof
mov edx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + 0E4h], offset _fseek
mov eax, dword ptr ds:[_RwEngineInstance]
mov dword ptr [eax + 0E8h], offset _fflush
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, 1
mov dword ptr [ecx + 0ECh], offset _ftell
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

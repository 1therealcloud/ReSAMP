.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr18OpenFileForWritingEPKc:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
public WriteDirFile__10CDirectoryFPCc
.text segment byte public use32 'CODE'
WriteDirFile__10CDirectoryFPCc:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push edi
push eax
mov esi, ecx
call near ptr _ZN8CFileMgr18OpenFileForWritingEPKc
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi]
shl ecx, 5
push ecx
mov edi, eax
push edx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
push edi
mov ebx, eax
call near ptr _ZN8CFileMgr9CloseFileEi
mov eax, dword ptr [esi + 8]
add esp, 014h
shl eax, 5
pop edi
cmp ebx, eax
pop esi
sete al
pop ebx
ret 4
db 090h,090h,090h
.text ends
end

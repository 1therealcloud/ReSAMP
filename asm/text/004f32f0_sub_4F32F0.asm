.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern __imp__DeleteFileA@4:byte
extern __imp__TerminateThread@8:byte
extern aSaUfiles_dat:byte
extern aSaUtrax_dat:byte
extern gta_empty_string:byte
public _sub_4F32F0
.text segment byte public use32 'CODE'
_sub_4F32F0:
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
push 0
push eax
call dword ptr ds:[__imp__TerminateThread@8]
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
mov edi, dword ptr ds:[__imp__DeleteFileA@4]
push offset aSaUfiles_dat
call edi
push offset aSaUtrax_dat
call edi
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 4
pop edi
mov dword ptr [esi + 018h], 0
pop esi
ret
.text ends
end

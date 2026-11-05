.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr10ms_dirNameE:byte
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdaPv:near
extern _ZdlPv:near
extern _Znaj:near
extern __imp__CoInitialize@4:byte
extern __imp__CoUninitialize@0:byte
extern __imp__lstrcatA@8:byte
extern __imp__lstrcpyA@8:byte
extern __imp__lstrlenA@4:byte
extern _eh_handler_4f4a20:near
extern _writeSaUtraxDat:near
extern aSaUfiles_dat:byte
extern aSaUtrax_dat:byte
extern aUserTracks:byte
extern aWb:byte
extern gta_empty_string:byte
extern unk_ba67f4:byte
public _writeUtraxThread
public loc_4f4a8a
public loc_4f4b0e
public loc_4f4b10
public loc_4f4b44
public loc_4f4b76
public loc_4f4b81
.text segment byte public use32 'CODE'
_writeUtraxThread:
push -1
push offset _eh_handler_4f4a20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
push edi
xor ebx, ebx
push ebx
mov dword ptr [esp + 0Ch], ebx
call dword ptr ds:[__imp__CoInitialize@4]
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 024h], ebx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset aWb
push offset aSaUfiles_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
add esp, 8
cmp edi, ebx
jne short loc_4f4a8a
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [eax + 018h], 3
mov eax, dword ptr [esp + 010h]
cmp eax, ebx
jmp near ptr loc_4f4b76
loc_4f4a8a:
push ebp
push esi
push offset _ZN8CFileMgr10ms_dirNameE
call dword ptr ds:[__imp__lstrlenA@4]
add eax, 0Fh
push eax
call near ptr _Znaj
add esp, 4
mov esi, eax
push offset _ZN8CFileMgr10ms_dirNameE
push esi
call dword ptr ds:[__imp__lstrcpyA@8]
push offset aUserTracks
push esi
call dword ptr ds:[__imp__lstrcatA@8]
mov ebp, dword ptr [esp + 034h]
push ebx
lea ecx, [esp + 014h]
push ecx
push edi
lea edx, [esp + 020h]
push edx
push esi
mov ecx, ebp
call near ptr _writeSaUtraxDat
push esi
mov ebx, eax
call near ptr _ZdaPv
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
push offset aWb
push offset aSaUtrax_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 010h
cmp ebx, 1
mov edi, eax
jne short loc_4f4b0e
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax]
push 0Ch
push ecx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
loc_4f4b0e:
xor esi, esi
loc_4f4b10:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_4f4b44
mov eax, dword ptr [esp + 01Ch]
sub eax, ecx
sar eax, 2
cmp esi, eax
jae short loc_4f4b44
mov edx, dword ptr [ecx + esi*4]
push 0Ch
push edx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + esi*4]
push ecx
call near ptr _ZdlPv
add esp, 010h
inc esi
jmp short loc_4f4b10
loc_4f4b44:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
mov dword ptr ds:[unk_ba67f4], 0
add esp, 8
mov dword ptr [ebp + 018h], 2
call dword ptr ds:[__imp__CoUninitialize@0]
mov eax, dword ptr [esp + 018h]
pop esi
pop ebp
test eax, eax
loc_4f4b76:
je short loc_4f4b81
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f4b81:
mov ecx, dword ptr [esp + 01Ch]
pop edi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

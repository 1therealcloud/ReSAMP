.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern DefaultPCSaveFileName:byte
extern PcSaveHelper:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern __imp__DeleteFileA@4:byte
extern aSI_b:byte
extern mode:byte
extern sprintf:near
public _ZN8C_PcSave10DeleteSlotEa
public loc_619133
.text segment byte public use32 'CODE'
_ZN8C_PcSave10DeleteSlotEa:
movsx eax, byte ptr [esp + 4]
sub esp, 0104h
inc eax
push eax
push offset DefaultPCSaveFileName
lea ecx, [esp + 8]
push offset aSI_b
push ecx
mov dword ptr ds:[PcSaveHelper], 0
call near ptr sprintf
add esp, 010h
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
call dword ptr ds:[__imp__DeleteFileA@4]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push offset mode
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
je short loc_619133
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
xor al, al
add esp, 0104h
ret 4
loc_619133:
mov al, 1
add esp, 0104h
ret 4
db 090h,090h
.text ends
end

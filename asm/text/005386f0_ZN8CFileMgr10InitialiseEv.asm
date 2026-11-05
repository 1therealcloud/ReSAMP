.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr14ms_rootDirNameE:byte
extern _getcwd:near
extern unk_859f7c:byte
public _ZN8CFileMgr10InitialiseEv
public loc_538710
.text segment byte public use32 'CODE'
_ZN8CFileMgr10InitialiseEv:
push edi
push 080h
push offset _ZN8CFileMgr14ms_rootDirNameE
call near ptr _getcwd
mov edi, offset _ZN8CFileMgr14ms_rootDirNameE
add esp, 8
dec edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_538710:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_538710
mov ax, word ptr ds:[unk_859f7c]
mov word ptr [edi], ax
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

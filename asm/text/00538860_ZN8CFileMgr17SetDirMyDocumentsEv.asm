.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _InitUserDirectories:near
extern _ZN8CFileMgr10ms_dirNameE:byte
extern __chdir:near
public _ZN8CFileMgr17SetDirMyDocumentsEv
public loc_538870
.text segment byte public use32 'CODE'
_ZN8CFileMgr17SetDirMyDocumentsEv:
call near ptr _InitUserDirectories
mov edx, offset _ZN8CFileMgr10ms_dirNameE
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_538870:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx], cl
inc edx
test cl, cl
jne short loc_538870
push offset _ZN8CFileMgr10ms_dirNameE
call near ptr __chdir
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

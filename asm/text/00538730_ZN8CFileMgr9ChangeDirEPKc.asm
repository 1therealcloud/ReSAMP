.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr10ms_dirNameE:byte
extern _ZN8CFileMgr14ms_rootDirNameE:byte
extern __chdir:near
extern unk_859f7c:byte
public _ZN8CFileMgr9ChangeDirEPKc
public loc_538740
public loc_538752
public loc_538760
public loc_538770
public loc_538790
public loc_5387a6
public loc_5387b7
public loc_5387b8
.text segment byte public use32 'CODE'
_ZN8CFileMgr9ChangeDirEPKc:
push ebx
mov ebx, dword ptr [esp + 8]
cmp byte ptr [ebx], 05Ch
jne short loc_538752
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_538740:
mov cl, byte ptr [eax + _ZN8CFileMgr14ms_rootDirNameE]
mov byte ptr [eax + _ZN8CFileMgr10ms_dirNameE], cl
inc eax
test cl, cl
jne short loc_538740
inc ebx
loc_538752:
cmp byte ptr [ebx], 0
je short loc_5387b8
mov eax, ebx
mov edx, ebx
jmp short loc_538760
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_538760:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_538760
push edi
mov edi, offset _ZN8CFileMgr10ms_dirNameE
sub eax, edx
dec edi
loc_538770:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_538770
push esi
mov ecx, eax
shr ecx, 2
mov esi, edx
rep movsd
mov ecx, eax
and ecx, 3
mov eax, ebx
rep movsb
lea edx, [eax + 1]
pop esi
nop
loc_538790:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_538790
sub eax, edx
cmp byte ptr [eax + ebx*1 - 1], 05Ch
je short loc_5387b7
mov edi, offset _ZN8CFileMgr10ms_dirNameE
dec edi
loc_5387a6:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_5387a6
mov ax, word ptr ds:[unk_859f7c]
mov word ptr [edi], ax
loc_5387b7:
pop edi
loc_5387b8:
pop ebx
mov dword ptr [esp + 4], offset _ZN8CFileMgr10ms_dirNameE
jmp near ptr __chdir
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

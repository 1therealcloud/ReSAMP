.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr10ms_dirNameE:byte
extern _ZN8CFileMgr14ms_rootDirNameE:byte
extern __chdir:near
extern unk_859f7c:byte
public _ZN8CFileMgr6SetDirEPKc
public loc_5387d2
public loc_5387f1
public loc_538801
public loc_538820
public loc_538836
public loc_538847
public loc_538848
.text segment byte public use32 'CODE'
_ZN8CFileMgr6SetDirEPKc:
xor eax, eax
loc_5387d2:
mov cl, byte ptr [eax + _ZN8CFileMgr14ms_rootDirNameE]
mov byte ptr [eax + _ZN8CFileMgr10ms_dirNameE], cl
inc eax
test cl, cl
jne short loc_5387d2
push ebx
mov ebx, dword ptr [esp + 8]
cmp byte ptr [ebx], 0
je short loc_538848
mov eax, ebx
mov edx, ebx
loc_5387f1:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_5387f1
push edi
mov edi, offset _ZN8CFileMgr10ms_dirNameE
sub eax, edx
dec edi
loc_538801:
mov cl, byte ptr [edi + 1]
inc edi
test cl, cl
jne short loc_538801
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
loc_538820:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_538820
sub eax, edx
cmp byte ptr [eax + ebx*1 - 1], 05Ch
je short loc_538847
mov edi, offset _ZN8CFileMgr10ms_dirNameE
dec edi
loc_538836:
mov al, byte ptr [edi + 1]
inc edi
test al, al
jne short loc_538836
mov ax, word ptr ds:[unk_859f7c]
mov word ptr [edi], ax
loc_538847:
pop edi
loc_538848:
pop ebx
mov dword ptr [esp + 4], offset _ZN8CFileMgr10ms_dirNameE
jmp near ptr __chdir
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

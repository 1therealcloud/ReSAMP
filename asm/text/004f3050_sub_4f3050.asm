.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr4SeekEiii:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _Znaj:near
extern aSaUfiles_dat:byte
extern gta_empty_string:byte
extern mode:byte
public sub_4f3050
public loc_4f3067
public loc_4f3097
.text segment byte public use32 'CODE'
sub_4f3050:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
movzx eax, word ptr [edi + 6]
cmp esi, eax
jl short loc_4f3067
pop edi
xor eax, eax
pop esi
ret 4
loc_4f3067:
push ebp
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
push offset mode
push offset aSaUfiles_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
push offset gta_empty_string
mov ebp, eax
call near ptr _ZN8CFileMgr6SetDirEPKc
add esp, 0Ch
test ebp, ebp
jge short loc_4f3097
pop ebp
pop edi
xor eax, eax
pop esi
ret 4
loc_4f3097:
mov ecx, dword ptr [edi]
lea esi, [esi + esi*2]
shl esi, 2
mov edx, dword ptr [esi + ecx*1 + 4]
inc edx
push ebx
push edx
call near ptr _Znaj
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + eax*1]
push 0
push ecx
push ebp
call near ptr _ZN8CFileMgr4SeekEiii
mov edx, dword ptr [edi]
mov eax, dword ptr [esi + edx*1 + 4]
push eax
push ebx
push ebp
call near ptr _ZN8CFileMgr4ReadEiPci
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + ecx*1 + 4]
add esp, 020h
mov byte ptr [ebx + edx*1], 0
mov eax, ebx
pop ebx
pop ebp
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

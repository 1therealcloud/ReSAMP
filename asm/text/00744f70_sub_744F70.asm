.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_CloseHandle:byte
extern __imp_CreateDirectoryA:byte
extern __imp_CreateFileA:byte
public _sub_744F70
public loc_744f9e
.text segment byte public use32 'CODE'
_sub_744F70:
push esi
mov esi, dword ptr [esp + 8]
push 0
push 02000080h
push 3
push 0
push 1
push 080000000h
push esi
call dword ptr ds:[__imp_CreateFileA]
cmp eax, -1
jne short loc_744f9e
push 0
push esi
call dword ptr ds:[__imp_CreateDirectoryA]
pop esi
ret
loc_744f9e:
push eax
call dword ptr ds:[__imp_CloseHandle]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

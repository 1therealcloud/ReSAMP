.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
extern __imp__CreateDirectoryA@8:byte
extern __imp__CreateFileA@28:byte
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
call dword ptr ds:[__imp__CreateFileA@28]
cmp eax, -1
jne short loc_744f9e
push 0
push esi
call dword ptr ds:[__imp__CreateDirectoryA@8]
pop esi
ret
loc_744f9e:
push eax
call dword ptr ds:[__imp__CloseHandle@4]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

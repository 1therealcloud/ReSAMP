.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_4F3980
public loc_4f399d
.text segment byte public use32 'CODE'
_sub_4F3980:
mov al, byte ptr [esp + 4]
test al, al
push esi
mov esi, ecx
je short loc_4f399d
cmp dword ptr [esi + 018h], 010h
jb short loc_4f399d
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f399d:
mov dword ptr [esi + 018h], 0Fh
mov dword ptr [esi + 014h], 0
mov byte ptr [esi + 4], 0
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree10InsertTreeEhhh:near
extern _ZN8COctTree8ms_levelE:byte
public _ZN12COctTreeBase10InsertTreeEhhh
public loc_5a7740
.text segment byte public use32 'CODE'
_ZN12COctTreeBase10InsertTreeEhhh:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, esi
mov dword ptr ds:[_ZN8COctTree8ms_levelE], 0
call near ptr _ZN8COctTree10InsertTreeEhhh
test al, al
je short loc_5a7740
dec dword ptr [esi + 028h]
mov al, 1
pop esi
ret 0Ch
loc_5a7740:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CDirectory__DirectoryInfo__FindItem:near
public _ZN10CDirectory8FindItemEPKcRjS2_
public loc_5324c5
.text segment byte public use32 'CODE'
_ZN10CDirectory8FindItemEPKcRjS2_:
mov eax, dword ptr [esp + 4]
push eax
call near ptr CDirectory__DirectoryInfo__FindItem
test eax, eax
je short loc_5324c5
movzx ecx, word ptr [eax + 4]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
mov eax, dword ptr [eax]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
mov al, 1
ret 0Ch
loc_5324c5:
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end

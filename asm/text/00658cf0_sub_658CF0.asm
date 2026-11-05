.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_56cf20:near
extern sub_56cf90:near
public _sub_658CF0
.text segment byte public use32 'CODE'
_sub_658CF0:
mov eax, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
push 1
push eax
push ecx
mov dword ptr [esi + 018h], 0
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56cf90
mov dword ptr [esi + 018h], eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

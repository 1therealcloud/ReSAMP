.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_56cf20:near
extern sub_56d050:near
public sub_658cc0
.text segment byte public use32 'CODE'
sub_658cc0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
push 1
push eax
mov dword ptr [esi + 018h], 0
call near ptr sub_56cf20
mov ecx, eax
call near ptr sub_56d050
mov dword ptr [esi + 018h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1670:near
extern sub_5f1fa0:near
public _sub_5F2B80
.text segment byte public use32 'CODE'
_sub_5F2B80:
mov ecx, dword ptr [esp + 8]
sub esp, 030h
push esi
mov esi, dword ptr [esp + 038h]
lea eax, [esp + 4]
push eax
push ecx
push esi
call near ptr sub_5f1fa0
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 04Ch]
push edx
push eax
lea ecx, [esp + 018h]
push ecx
push esi
call near ptr sub_5f1670
add esp, 01Ch
pop esi
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

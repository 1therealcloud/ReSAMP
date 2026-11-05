.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_607a90:near
public sub_6221d0
.text segment byte public use32 'CODE'
sub_6221d0:
sub esp, 014h
xor eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], eax
mov byte ptr [esp + 0Ch], al
mov byte ptr [esp + 0Dh], al
mov byte ptr [esp + 011h], al
mov byte ptr [esp + 012h], al
lea eax, [esp + 018h]
push eax
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [eax + 047Ch]
lea ecx, [esp + 4]
push ecx
push 010h
add edx, 0130h
push edx
push 4
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 028h], 1
call near ptr sub_607a90
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end

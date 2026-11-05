.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _rand:near
extern unk_858c7c:byte
public sub_5e9640
.text segment byte public use32 'CODE'
sub_5e9640:
sub esp, 0Ch
fld dword ptr [ecx + 058h]
mov eax, dword ptr [ecx + 058h]
fchs
mov dword ptr [esp + 8], eax
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 8]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fmulp st(1), st(0)
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

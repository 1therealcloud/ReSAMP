.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d60c0:near
extern unk_859060:byte
extern unk_8830b8:byte
public sub_7d6030
.text segment byte public use32 'CODE'
sub_7d6030:
sub esp, 0Ch
fld qword ptr [esp + 018h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 4]
db 0D9h,07Ch,024h,00h ; fnstcw word ptr [esp]
fld dword ptr [esp + 4]
db 066h,08Bh,044h,024h,00h ; mov ax, word ptr [esp]
or ah, 0Ch
mov word ptr [esp + 018h], ax
fldcw word ptr [esp + 018h]
fistp dword ptr [esp + 8]
db 0D9h,06Ch,024h,00h ; fldcw word ptr [esp]
fld qword ptr [esp + 020h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 4]
fnstcw word ptr [esp + 020h]
fld dword ptr [esp + 4]
mov ax, word ptr [esp + 020h]
or ah, 0Ch
mov word ptr [esp + 018h], ax
fldcw word ptr [esp + 018h]
db 0DBh,05Ch,024h,00h ; fistp dword ptr [esp]
fldcw word ptr [esp + 020h]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 014h]
push ecx
push edx
push eax
call near ptr sub_7d60c0
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

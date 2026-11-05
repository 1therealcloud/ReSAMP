.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_49AB90
.text segment byte public use32 'CODE'
_sub_49AB90:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
db 0C7h,044h,024h,00h,015h,00h,00h,00h ; mov dword ptr [esp], 0x15
mov dword ptr [esp + 4], 042h
mov dword ptr [esp + 8], 050h
mov dword ptr [esp + 0Ch], 014Fh
mov dword ptr [esp + 010h], 016h
mov dword ptr [esp + 014h], 0F5h
db 08Bh,044h,084h,00h ; mov eax, dword ptr [esp + eax*4]
add esp, 018h
ret
db 090h
.text ends
end

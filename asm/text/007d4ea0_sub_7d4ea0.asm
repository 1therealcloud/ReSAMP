.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4ea0
.text segment byte public use32 'CODE'
sub_7d4ea0:
mov eax, dword ptr [esp + 4]
test eax, eax
db 074h,021h ; je 0x7d4ec9
mov eax, dword ptr [esp + 8]
test eax, eax
db 074h,019h ; je 0x7d4ec9
test byte ptr [eax + 8], 020h
db 074h,013h ; je 0x7d4ec9
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
db 074h,0Bh ; je 0x7d4ec9
add eax, 05Ah
mov dword ptr [ecx], eax
db 0B8h,020h,00h,00h,00h,0C3h
.text ends
end

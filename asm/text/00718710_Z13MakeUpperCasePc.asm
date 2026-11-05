.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13MakeUpperCasePc
public loc_718720
public loc_71872e
public loc_718736
.text segment byte public use32 'CODE'
_Z13MakeUpperCasePc:
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx], 0
je short loc_718736
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_718720:
mov al, byte ptr [ecx]
cmp al, 061h
jb short loc_71872e
cmp al, 07Ah
ja short loc_71872e
sub al, 020h
mov byte ptr [ecx], al
loc_71872e:
mov al, byte ptr [ecx + 1]
inc ecx
test al, al
jne short loc_718720
loc_718736:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

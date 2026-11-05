.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13MakeLowerCasePc
public loc_718750
public loc_71875e
public loc_718766
.text segment byte public use32 'CODE'
_Z13MakeLowerCasePc:
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx], 0
je short loc_718766
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_718750:
mov al, byte ptr [ecx]
cmp al, 041h
jb short loc_71875e
cmp al, 05Ah
ja short loc_71875e
add al, 020h
mov byte ptr [ecx], al
loc_71875e:
mov al, byte ptr [ecx + 1]
inc ecx
test al, al
jne short loc_718750
loc_718766:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end

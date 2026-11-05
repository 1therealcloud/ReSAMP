.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z13GxtCharStrlenPKc
public loc_7186a0
public loc_7186a9
.text segment byte public use32 'CODE'
_Z13GxtCharStrlenPKc:
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [ecx]
xor eax, eax
test dl, dl
je short loc_7186a9
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7186a0:
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
test dl, dl
jne short loc_7186a0
loc_7186a9:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

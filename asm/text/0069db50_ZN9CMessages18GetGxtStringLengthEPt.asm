.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CMessages18GetGxtStringLengthEPt
public loc_69db60
public loc_69db69
.text segment byte public use32 'CODE'
_ZN9CMessages18GetGxtStringLengthEPt:
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [ecx]
xor eax, eax
test dl, dl
je short loc_69db69
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_69db60:
mov dl, byte ptr [ecx + 1]
inc eax
inc ecx
test dl, dl
jne short loc_69db60
loc_69db69:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end

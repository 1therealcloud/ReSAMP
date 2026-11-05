.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager27ClearSimButtonPressCheckersEv
public loc_52dda0
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager27ClearSimButtonPressCheckersEv:
lea eax, [ecx + 012D4h]
mov edx, 4
xor cl, cl
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_52dda0:
mov byte ptr [eax - 4], cl
mov byte ptr [eax], cl
mov byte ptr [eax + 4], cl
mov byte ptr [eax + 8], cl
inc eax
dec edx
jne short loc_52dda0
ret
.text ends
end

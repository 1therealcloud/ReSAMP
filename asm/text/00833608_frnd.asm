.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __frnd
.text segment byte public use32 'CODE'
__frnd:
push ecx
push ecx
fld qword ptr [esp + 0Ch]
frndint
db 0DDh,05Ch,024h,00h ; fstp qword ptr [esp]
db 0DDh,044h,024h,00h ; fld qword ptr [esp]
pop ecx
pop ecx
ret
.text ends
end

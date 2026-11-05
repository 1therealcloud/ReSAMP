.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7c3f40
.text segment byte public use32 'CODE'
sub_7c3f40:
pfrsqrt mm1, mm0
movq mm2, mm1
pfmul mm1, mm1
pfrsqit1 mm1, mm0
pfrcpit2 mm1, mm2
pfmul mm0, mm1
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3d40:near
extern unk_8deccc:byte
public sub_7c3e40
.text segment byte public use32 'CODE'
sub_7c3e40:
call near ptr sub_7c3d40
movd mm1, dword ptr ds:[unk_8deccc]
pfmul mm0, mm1
ret
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
.text ends
end

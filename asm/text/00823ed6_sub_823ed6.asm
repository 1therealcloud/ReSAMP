.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_823db1:near
public sub_823ed6
.text segment byte public use32 'CODE'
sub_823ed6:
push 1
call near ptr sub_823db1
pop ecx
ret
db 0B8h,030h,02Ch,08Eh,00h,0C3h
.text ends
end

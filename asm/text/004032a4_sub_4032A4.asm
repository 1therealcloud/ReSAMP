.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4032A4
public loc_4032ac
.text segment byte public use32 'CODE'
_sub_4032A4:
push ebp
mov ebp, esp
push ebx
push esi
push edi
jmp short loc_4032ac
loc_4032ac:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end

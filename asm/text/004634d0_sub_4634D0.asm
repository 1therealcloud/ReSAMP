.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CDecision10SetDefaultEv:near
public _sub_4634D0
public loc_4634e0
.text segment byte public use32 'CODE'
_sub_4634D0:
push esi
push edi
mov esi, ecx
mov edi, 029h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4634e0:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_4634e0
pop edi
pop esi
ret
.text ends
end

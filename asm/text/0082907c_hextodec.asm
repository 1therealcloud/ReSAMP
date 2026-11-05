.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isdigit:near
public __hextodec
public loc_829090
.text segment byte public use32 'CODE'
__hextodec:
push esi
mov esi, eax
push esi
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_829090
and esi, 0FFFFFFDFh
sub esi, 7
loc_829090:
mov eax, esi
pop esi
ret
.text ends
end

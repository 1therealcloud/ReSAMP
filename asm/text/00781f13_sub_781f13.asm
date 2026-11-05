.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_781eb6:near
public sub_781f13
public loc_781f2e
.text segment byte public use32 'CODE'
sub_781f13:
push esi
push 010h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_781f2e
push dword ptr [esi + 4]
mov ecx, eax
call near ptr sub_781eb6
pop esi
ret
loc_781f2e:
xor eax, eax
pop esi
ret
.text ends
end

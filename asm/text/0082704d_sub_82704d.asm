.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public sub_82704d
public loc_827067
.text segment byte public use32 'CODE'
sub_82704d:
call near ptr __getptd
cmp dword ptr [eax + 080h], 0
jle short loc_827067
call near ptr __getptd
add eax, 080h
dec dword ptr [eax]
loc_827067:
ret
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_88ce24:byte
public _TestDefaultCountry
public loc_8306de
public loc_8306f7
.text segment byte public use32 'CODE'
_TestDefaultCountry:
xor eax, eax
loc_8306de:
mov cx, word ptr [esp + 4]
cmp cx, word ptr [eax + unk_88ce24]
je short loc_8306f7
inc eax
inc eax
cmp eax, 014h
jb short loc_8306de
xor eax, eax
inc eax
ret
loc_8306f7:
xor eax, eax
ret
.text ends
end

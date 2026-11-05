.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MD5Final:near
extern unk_c9e000:byte
extern unk_c9e058:byte
public md5
.text segment byte public use32 'CODE'
md5:
lea eax, ds:[unk_c9e000]
push eax
call near ptr _MD5Final
add esp, 4
lea esi, ds:[unk_c9e058]
ret
.text ends
end

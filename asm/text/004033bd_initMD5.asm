.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MD5Init:near
extern unk_c9e000:byte
public initMD5_
.text segment byte public use32 'CODE'
initMD5_:
lea eax, ds:[unk_c9e000]
push eax
call near ptr _MD5Init
add esp, 4
ret
.text ends
end

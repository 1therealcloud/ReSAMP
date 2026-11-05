.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MD5Update:near
extern unk_c9e000:byte
public _sub_4033CD
.text segment byte public use32 'CODE'
_sub_4033CD:
push ecx
push esi
lea eax, ds:[unk_c9e000]
push eax
call near ptr _MD5Update
add esp, 0Ch
ret
.text ends
end

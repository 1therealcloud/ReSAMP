.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_caf004:byte
public sub_85742b
_rwcseg segment byte public use32 'CODE'
sub_85742b:
fldcw word ptr ds:[unk_caf004]
ret
_rwcseg ends
end

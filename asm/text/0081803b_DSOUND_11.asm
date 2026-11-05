.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_DSOUND_11:byte
public DSOUND_11
.text segment byte public use32 'CODE'
DSOUND_11:
jmp dword ptr ds:[__imp_DSOUND_11]
.text ends
end

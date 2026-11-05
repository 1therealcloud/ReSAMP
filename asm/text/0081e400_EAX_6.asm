.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__EAXDirectSoundCreate8@12:byte
public EAX_6
.text segment byte public use32 'CODE'
EAX_6:
jmp dword ptr ds:[__imp__EAXDirectSoundCreate8@12]
.text ends
end

.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern trapDisplay:byte
extern triggerDisplay:byte
public _Z18SecuromDisplayInitv
.text segment byte public use32 'CODE'
_Z18SecuromDisplayInitv:
push edi
mov eax, 03E8h
mov ecx, 020h
mov edi, offset trapDisplay
rep stosd
mov ecx, 020h
mov edi, offset triggerDisplay
rep stosd
pop edi
ret
.text ends
end

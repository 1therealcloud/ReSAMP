.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _store_dt
.text segment byte public use32 'CODE'
_store_dt:
push esi
cdq
push 0Ah
pop esi
idiv esi
pop esi
add al, 030h
mov byte ptr [ecx], al
inc ecx
add dl, 030h
mov byte ptr [ecx], dl
lea eax, [ecx + 1]
ret
.text ends
end

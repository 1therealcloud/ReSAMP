.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_49d400
public loc_49d416
.text segment byte public use32 'CODE'
sub_49d400:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 1
and eax, 03FFFh
cmp eax, 02EE0h
jae short loc_49d416
mov al, 2
ret
loc_49d416:
cmp eax, 03C18h
sbb al, al
inc al
ret
.text ends
end

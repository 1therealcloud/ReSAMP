.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_888490:byte
public unknown_libname_66
public loc_828f29
.text segment byte public use32 'CODE'
unknown_libname_66:
test eax, 080000h
je short loc_828f29
mov eax, 7
ret
loc_828f29:
fadd qword ptr ds:[unk_888490]
mov eax, 1
ret
.text ends
end

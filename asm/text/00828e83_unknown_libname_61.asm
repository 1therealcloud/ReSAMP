.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_61
public loc_828e89
.text segment byte public use32 'CODE'
unknown_libname_61:
or cl, cl
je short loc_828e89
fchs
loc_828e89:
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end

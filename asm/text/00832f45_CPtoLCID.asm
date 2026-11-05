.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPtoLCID
public loc_832f5c
public loc_832f62
public loc_832f68
public loc_832f6e
.text segment byte public use32 'CODE'
_CPtoLCID:
sub eax, 03A4h
je short loc_832f6e
sub eax, 4
je short loc_832f68
sub eax, 0Dh
je short loc_832f62
dec eax
je short loc_832f5c
xor eax, eax
ret
loc_832f5c:
mov eax, 0404h
ret
loc_832f62:
mov eax, 0412h
ret
loc_832f68:
mov eax, 0804h
ret
loc_832f6e:
mov eax, 0411h
ret
.text ends
end
